import sys
import os
import json
import re
import secrets
from github import Github, Auth, InputGitTreeElement
import base64
import hashlib
import gzip
import tomllib
from itertools import islice
import requests
from game_images import normalized_image


# using an access token
auth = Auth.Token(os.getenv("GITHUB_TOKEN"))
git = Github(auth=auth)

repo = git.get_repo(os.getenv("GITHUB_REPOSITORY"))


_master_branch = "main"

event_path = os.environ['GITHUB_EVENT_PATH']
with open(event_path, 'r') as epfile:
  event_data = json.load(epfile)

pull_request_number = event_data['pull_request']['number']

print("Handling Pull Request Number: " + str(pull_request_number))

#get pr
pr = repo.get_pull(pull_request_number)

# Get the master branch
master_branch = repo.get_branch(_master_branch)

# Get the gameList
gameListC = repo.get_contents("Games/GameList.json", ref=master_branch.commit.sha)
gameList = gameListC.decoded_content.decode('utf-8')

# Get the starboard
starboardC = repo.get_contents("Games/Starboard.json", ref=master_branch.commit.sha)
starboard = starboardC.decoded_content.decode('utf-8')

# Get the updateHistory
gameUpdatesC = repo.get_contents("Recent/GameUpdates.json", ref=master_branch.commit.sha)
gameUpdates = gameUpdatesC.decoded_content.decode('utf-8')

start_sha = pr.head.sha

print(f"Start head SHA: {start_sha}")

# Populated by get_file_arrays(): maps PR file path -> blob SHA. Lets
# get_content_by_name fetch the blob directly instead of doing a separate
# get_contents() call just to look up the SHA.
_pr_file_sha_cache = {}

def get_file_arrays():
  # Classify every file in the PR by its GitHub status. Auto-merge only handles
  # 'added' and 'modified'; everything else ('removed', 'renamed', 'copied',
  # 'changed', 'unchanged') is collected into other_files so main() can bail
  # out with a clear message.
  print(f"looking up pr {pr.number}: {pr.merge_commit_sha}")
  files = list(pr.get_files())
  for file in files:
    print(f"{file.filename} : {file.status}")
    _pr_file_sha_cache[file.filename] = file.sha

  added_files = [f.filename for f in files if f.status == 'added']
  modified_files = [f.filename for f in files if f.status == 'modified']
  other_files = [(f.filename, f.status) for f in files if f.status not in ('added', 'modified')]

  return added_files, modified_files, other_files

def get_bytes_by_name(filename):
  # Use the SHA cached from pr.get_files() so we skip the separate
  # get_contents() round-trip. Fall back to a contents lookup only if the
  # cache miss is real (shouldn't happen in normal flow).
  sha = _pr_file_sha_cache.get(filename)
  if sha is None:
    sha = repo.get_contents(filename, ref=pr.head.sha).sha
  blob = repo.get_git_blob(sha)
  return base64.b64decode(blob.content)


def get_content_by_name(filename):
  return get_bytes_by_name(filename).decode("utf8")


def write_to_env(var, value):
  delimiter = "EOF_" + secrets.token_hex(16)

  with open(os.getenv('GITHUB_ENV'), "a") as myfile:
    print(var + "<<" + delimiter, file=myfile)
    print(value, file=myfile)
    print(delimiter, file=myfile)

  print(var + "=" + value)


def env_comment(type, msg):
  write_to_env("ACTION_STATUS", type)
  if type == "success":
    write_to_env("ACTION_MESSAGE", "Good news! Your commit passed all checks and is ready to merge, thanks!\n" + msg)
  else:
    write_to_env("ACTION_MESSAGE", "Hey there, your pull request could not be merged automatically.\n\n" + msg + 
                 "\n\nYou can close this commit or wait for manual acceptance if you belive this was unexpected. You can" + 
                 " ignore this and wait if your pull request was NOT for updating or adding games.")
  

def compress_string(data):
  compressed_data = gzip.compress(data.encode())
  # This now returns bytes, which is what we need for the new commit function
  return compressed_data



def is_valid_json(json_str):
  try:
    json.loads(json_str)
    return True
  except json.JSONDecodeError:
    return False


def check_for_malicious_code(json_str):
  # Check for potential links
  links = re.findall(r'https?://\S+', json_str)
  if links:
    print("Potential links found:")
    for link in links:
      if link.startswith('https://github.com/'):
        break
      print(link)
      return True, "Potential links found"
  
  # Check for JavaScript code
  javascript_code = re.findall(r'<script\b[^<]*(?:(?!<\/script>)<[^<]*)*<\/script>', json_str, re.IGNORECASE)
  if javascript_code:
    print("Potential JavaScript code found:")
    for code in javascript_code:
      print(code)
    return True, "Potential JavaScript code found."
  
  return False, ""


def check_ntfs_compatibility(files):
  forbidden = re.compile(r'[<>:"\\|?*\x00-\x1f]')
  reserved_names = {'CON', 'PRN', 'AUX', 'NUL'} | {f'COM{i}' for i in range(1, 10)} | {f'LPT{i}' for i in range(1, 10)}

  for file_name in files:
    for seg in file_name.split('/')[2:]:
      if not seg:
        continue
      bad = forbidden.search(seg)
      if bad:
        st = "Path " + file_name + " cannot be checked out on Windows. Segment '" + seg + "' contains the reserved character '" + bad.group(0) + "'. Folder and file names must not contain <>:\"\\|?* or control characters."
        print(st)
        return False, st
      if seg.endswith(' ') or seg.endswith('.'):
        st = "Path " + file_name + " cannot be checked out on Windows. Segment '" + seg + "' ends with a space or period."
        print(st)
        return False, st
      stem = seg.split('.', 1)[0].upper()
      if stem in reserved_names:
        st = "Path " + file_name + " cannot be checked out on Windows. Segment '" + seg + "' uses the reserved device name '" + stem + "'."
        print(st)
        return False, st
  return True, ""


ENGINE_FILES = {
  'Unity-Engine': (['ClassesInfo.json', 'EnumsInfo.json', 'OffsetsInfo.json', 'StructsInfo.json'], ['FunctionsInfo.json']),
  'Unreal-Engine-3': (['ClassesInfo.json', 'EnumsInfo.json', 'OffsetsInfo.json', 'StructsInfo.json'], ['FunctionsInfo.json']),
  'Unreal-Engine-4': (['ClassesInfo.json', 'EnumsInfo.json', 'OffsetsInfo.json', 'StructsInfo.json'], ['FunctionsInfo.json']),
  'Unreal-Engine-5': (['ClassesInfo.json', 'EnumsInfo.json', 'OffsetsInfo.json', 'StructsInfo.json'], ['FunctionsInfo.json']),
  'Source-Engine': (['ClassesInfo.json', 'OffsetsInfo.json', 'InterfacesInfo.json'], ['StructsInfo.json', 'EnumsInfo.json', 'FunctionsInfo.json']),
}

PLATFORMS = ['Steam', 'Epic', 'Xbox', 'Official', 'Android', 'iOS']

PLATFORM_SUFFIX = re.compile(r'[-_ ](steam|epic|epic-games|egs|xbox|xbox-app|xboxapp|gamepass|game-pass|microsoft-store|ms-store|windows-store|official|android|ios)$', re.IGNORECASE)

CONFIG_FILE = 'UEDumper.toml'
DECRYPTION_FILE = 'UEDumper.lua'
CONFIG_FILES = [CONFIG_FILE, DECRYPTION_FILE]
MAX_CONFIG_SIZE = 256 * 1024


def is_config_file(file_name):
  return os.path.basename(file_name) in CONFIG_FILES


def check_config_files(config_files):
  # Validates the optional UEDumper engine config and decryption script of a platform
  # and returns their compressed copies plus the GameList flags they set.
  binary_files = {}
  flags = {}

  for file_name in config_files:
    try:
      content = get_content_by_name(file_name)
    except UnicodeDecodeError:
      return False, file_name + " has to be UTF-8 text.", {}, {}

    if len(content.encode()) > MAX_CONFIG_SIZE:
      return False, file_name + " is larger than " + str(MAX_CONFIG_SIZE // 1024) + " KB.", {}, {}

    if '\x00' in content:
      return False, file_name + " has to be text.", {}, {}

    _res, _str = check_for_malicious_code(content)
    if _res:
      return False, file_name + ": " + _str, {}, {}

    if os.path.basename(file_name) == CONFIG_FILE:
      try:
        config = tomllib.loads(content)
      except tomllib.TOMLDecodeError as error:
        return False, file_name + " isn't valid TOML: " + str(error), {}, {}

      engine_table = config.get('Engine')
      if not isinstance(engine_table, dict) or not isinstance(engine_table.get('Version'), str):
        return False, file_name + " has no [Engine] Version. Upload the engine config UEDumper saves in Configs.", {}, {}

      flags['config'] = True
    else:
      flags['decryption'] = True

    binary_files[file_name + ".gz"] = compress_string(content)

  return True, "", binary_files, flags


def apply_config_flags(platform_entry, flags):
  for flag in flags:
    platform_entry[flag] = True


def check_config_only(config_files):
  bRes, sRes, binary_files, flags = check_config_files(config_files)
  if not bRes:
    print(sRes)
    return False, sRes

  gameListData = json.loads(gameList)

  engine, game_folder = config_files[0].split('/')[1:3]
  platform = file_platform(config_files)
  game_label = game_folder + " (" + platform + ")"

  apply_config_flags(find_platform(find_game(gameListData, engine, game_folder), platform), flags)

  text_files_to_commit = {
      "Games/GameList.json": json.dumps(gameListData),
      "Recent/GameUpdates.json": gameUpdates,
  }

  if not commit_all_changes_at_once(f"Update the UEDumper config for {game_label}", text_files_to_commit, binary_files, config_files):
    return False, "Failed to create the commit. Please check the logs."

  return True, "Successfully updated the UEDumper config for " + game_label + "! You can now view it on the website."


def basic_check(files):
  folder1 = 'Games'
  folder2_options = list(ENGINE_FILES)

  if any(file_name.split('/')[0] != folder1 for file_name in files):
    st = "A file is not in the Games folder. All files have to be in Games/(engine)/(Game)/(Platform)/."
    print(st)
    return False, st

  if any(file_name.count('/') not in (3, 4) for file_name in files):
    st = "Dump files have to be in Games/(engine)/(Game)/(Platform)/ and image.jpg in Games/(engine)/(Game)/."
    print(st)
    return False, st

  if any(file_name.split('/')[1] not in folder2_options for file_name in files):
    st = "A file is not in any supported engine (" + ', '.join(folder2_options) + ") folder. New engines are not supported by default."
    print(st)
    return False, st

  for file_name in files:
    is_image = os.path.basename(file_name) == 'image.jpg'

    is_game_image = file_name.count('/') == 3
    is_platform_image = file_name.count('/') == 4 and file_name.split('/')[3] in PLATFORMS

    if is_image and not (is_game_image or is_platform_image):
      st = "image.jpg has to be in Games/(engine)/(Game)/ or in its platform folder, not in " + file_name + "."
      print(st)
      return False, st

    if not is_image and (file_name.count('/') != 4 or file_name.split('/')[3] not in PLATFORMS):
      st = "Dump files have to be in a platform folder, Games/(engine)/(Game)/(" + '|'.join(PLATFORMS) + ")/, and " + file_name + " is not."
      print(st)
      return False, st

  if len({tuple(file_name.split('/')[1:3]) for file_name in files}) != 1:
    st = "The files have to belong to one game, not multiple games."
    print(st)
    return False, st

  platforms = {file_name.split('/')[3] for file_name in files if file_name.count('/') == 4}

  if len(platforms) != 1:
    st = "The files have to add or update one platform of one game. Found: " + (', '.join(sorted(platforms)) or "no dump files") + "."
    print(st)
    return False, st

  ok, msg = check_ntfs_compatibility(files)
  if not ok:
    return False, msg

  return True, ""


def file_platform(files):
  return next(file_name.split('/')[3] for file_name in files if file_name.count('/') == 4)


UPLOAD_BOT = os.getenv("UPLOAD_BOT", "")
UPLOADER_LINE = re.compile(r'^Uploader: ([A-Za-z0-9][A-Za-z0-9 _.-]{1,38})$', re.MULTILINE)


def pr_uploader():
  uploader_line = UPLOADER_LINE.search(pr.body or '') if UPLOAD_BOT and pr.user.login == UPLOAD_BOT else None
  if uploader_line:
    return {"name": uploader_line.group(1), "link": ""}

  return {
    "name": json.dumps(pr.user.login, ensure_ascii=False).replace("\"", ""),
    "link": json.dumps(pr.user.html_url, ensure_ascii=False).replace("\"", "")
  }


def find_game(game_list_data, engine, game_folder):
  for game in game_list_data['games']:
    if game['engine'] == engine and any(entry['location'].split('/')[0] == game_folder for entry in game['platforms']):
      return game

  return None


def find_platform(game, platform):
  return next((entry for entry in game['platforms'] if entry['platform'] == platform), None)


def normalize_name(text):
  return re.sub(r'[^a-z0-9]', '', text.lower())


RECENTLY_ADDED_IMAGES = 5


def game_image_path(file_name):
  return '/'.join(file_name.split('/')[:3]) + '/image.jpg'


def blob_bytes(sha):
  return base64.b64decode(repo.get_git_blob(sha).content)


def image_cleanup(tree_sha, text_files, binary_files, upload_files):
  tree_files = {entry.path: entry for entry in repo.get_git_tree(tree_sha, recursive=True).tree if entry.type == 'blob'}

  images_to_write = {}
  images_to_delete = []

  def is_untouched(path):
    return path not in upload_files and path not in binary_files and path not in images_to_write

  for path, entry in tree_files.items():
    if not path.startswith('Games/') or path.count('/') != 4 or not path.endswith('/image.jpg') or path in upload_files:
      continue

    game_image = game_image_path(path)

    if game_image not in tree_files and is_untouched(game_image):
      data = blob_bytes(entry.sha)
      images_to_write[game_image] = normalized_image(data) or data

    images_to_delete.append(path)

  game_list = json.loads(text_files["Games/GameList.json"])
  folders_by_hash = {
    platform["hash"]: 'Games/' + game["engine"] + '/' + platform["location"]
    for game in game_list["games"]
    for platform in game["platforms"]
  }

  recently_added = [update for update in json.loads(text_files["Recent/GameUpdates.json"])["updates"] if update["type"] == "Added"]

  for update in recently_added[:RECENTLY_ADDED_IMAGES]:
    if update["hash"] not in folders_by_hash:
      continue

    game_image = game_image_path(folders_by_hash[update["hash"]])

    if game_image not in tree_files or not is_untouched(game_image):
      continue

    image = normalized_image(blob_bytes(tree_files[game_image].sha))
    if image:
      images_to_write[game_image] = image

  return images_to_write, images_to_delete


# --- NEW FUNCTION TO COMMIT ALL FILES AT ONCE ---
def commit_all_changes_at_once(commit_message, text_files, binary_files, upload_files):
    """
    Creates a single commit with multiple file changes using the Git Data API.
    :param commit_message: The commit message.
    :param text_files: A dictionary of {path: content_string}.
    :param binary_files: A dictionary of {path: content_bytes}.
    :param upload_files: The paths in the pull request, which the commit must not touch.
    """
    try:
        # Get the reference for the master branch
        ref = repo.get_git_ref(f'heads/{_master_branch}')
        latest_commit = repo.get_git_commit(ref.object.sha)
        base_tree = latest_commit.tree

        try:
            images_to_write, images_to_delete = image_cleanup(base_tree.sha, text_files, binary_files, upload_files)
        except Exception as e:
            print(f"Skipping the image cleanup: {e}")
            images_to_write, images_to_delete = {}, []

        tree_elements = []

        # Process text files
        for path, content in text_files.items():
            blob = repo.create_git_blob(content, 'utf-8')
            tree_elements.append(InputGitTreeElement(path, '100644', 'blob', sha=blob.sha))
        
        # Process binary files (like .gz)
        for path, content in {**images_to_write, **binary_files}.items():
            # For binary content, we need to base64 encode it
            b64_content = base64.b64encode(content).decode('utf-8')
            blob = repo.create_git_blob(b64_content, 'base64')
            tree_elements.append(InputGitTreeElement(path, '100644', 'blob', sha=blob.sha))

        for path in images_to_delete:
            tree_elements.append(InputGitTreeElement(path, '100644', 'blob', sha=None))

        # Create the new tree
        new_tree = repo.create_git_tree(tree_elements, base_tree)

        # Create the new commit
        new_commit = repo.create_git_commit(
            message=commit_message,
            tree=new_tree,
            parents=[latest_commit]
        )

        # Update the branch reference to point to the new commit
        ref.edit(new_commit.sha)
        print(f"Successfully created a single commit with SHA: {new_commit.sha}")
        print(f"Image cleanup: {len(images_to_write)} written, {len(images_to_delete)} removed")
        return True
    except Exception as e:
        print(f"Failed to create commit: {e}")
        return False


def check_changed_files(changed_files, config_files):
  image_files = [file for file in changed_files if os.path.basename(file) == "image.jpg"]

  if any(file.count('/') == 3 for file in image_files):
    st = "The game's image.jpg can't be replaced in an update. Only upload the changed JSON files."
    print(st)
    return False, st

  changed_files = [file for file in changed_files if file not in image_files]

  required_files, optional_files = ENGINE_FILES[(changed_files or image_files)[0].split('/')[1]]
  all_allowed_files = required_files + optional_files

  if len(changed_files) < len(required_files) or len(changed_files) > len(all_allowed_files):
    st = "The amount of changed files must be " + str(len(required_files)) + " to " + str(len(all_allowed_files)) + " per commit. Required: " + ', '.join(required_files) + ". Optional: " + ', '.join(optional_files) + "."
    print(st)
    return False, st

  gameListData = json.loads(gameList)
  updateListData = json.loads(gameUpdates)
  starboardData = json.loads(starboard)

  engine, game_folder = changed_files[0].split('/')[1:3]
  platform = file_platform(changed_files)
  platform_entry = find_platform(find_game(gameListData, engine, game_folder), platform)
  game_label = game_folder + " (" + platform + ")"

  bRes, sRes, config_binary_files, config_flags = check_config_files(config_files)
  if not bRes:
    print(sRes)
    return False, sRes

  files_no_path = [os.path.basename(file) for file in changed_files]

  # All required files must be present, and any extra files must be from the optional list
  if not set(required_files).issubset(set(files_no_path)):
    st = "Missing required files. Required: " + ', '.join(required_files) + "."
    print(st)
    return False, st
  
  if not set(files_no_path).issubset(set(all_allowed_files)):
    st = "Unknown files found. Allowed files: " + ', '.join(all_allowed_files) + "."
    print(st)
    return False, st
  
  updated_at = 0
  for file in changed_files:
    f1 = get_content_by_name(file)
    if not is_valid_json(f1):
      st = "The file" + file + " is not a valid JSON file"
      print(st)
      return False, st
    
    print("checking " + file)
    
    _res, _str = check_for_malicious_code(f1)
    if _res:
      return False, _str
    print("file looks safe.")

    fileData = json.loads(f1) # Load once
    if updated_at == 0:
      updated_at = int(fileData.get('updated_at', 0))
      
    jsonVersion = fileData.get('version', 0)

    lowestVersion = 10201
    latestVersion = 10202
    doesntHaveLatestVersion = False

    if jsonVersion < lowestVersion:
      st = "File version too old. Please use the latest supported Dumper(s). Your Version: " + str(jsonVersion) + " Latest version: " + str(latestVersion)
      return False, st
    
    if jsonVersion != latestVersion:
        doesntHaveLatestVersion = True
  
  
  print("updated timestamp: " +  str(updated_at))

  gHash = 0
  gType = "Updated"
  gUploaded = updated_at
  gUploader = pr_uploader()

  platform_entry['uploaded'] = updated_at
  platform_entry['uploader'] = dict(gUploader)
  apply_config_flags(platform_entry, config_flags)
  gHash = platform_entry["hash"]

  new_update = {
    "type": gType,
    "hash": gHash,
    "uploaded": gUploaded,
    "uploader": gUploader
  }

  updateListData["updates"].insert(0, new_update)

  for entry in starboardData:
    if entry['name'] == gUploader['name']:
      entry['count'] += 1
      break
  else:
    starboardData.append(
      {'name': gUploader['name'], 
       'count': 1, 
       'url': gUploader['link'],
       'aurl': json.dumps(pr.user.avatar_url, ensure_ascii=False).replace("\"", "") 
       })

  # --- PREPARE FOR SINGLE COMMIT ---
  text_files_to_commit = {
      "Games/GameList.json": json.dumps(gameListData),
      "Recent/GameUpdates.json": json.dumps(updateListData),
      "Games/Starboard.json": json.dumps(starboardData)
  }

  binary_files_to_commit = {}
  for file in changed_files:
      content = get_content_by_name(file)
      compressed_data = compress_string(content)
      binary_files_to_commit[file + ".gz"] = compressed_data

  binary_files_to_commit.update(config_binary_files)

  commit_message = f"Update game files for {game_label}"
  
  if not commit_all_changes_at_once(commit_message, text_files_to_commit, binary_files_to_commit, changed_files + image_files + config_files):
      return False, "Failed to create the commit. Please check the logs."

  if doesntHaveLatestVersion:
    return True, "Successfully updated " + game_label + ", however the file(s) you uploaded are from generator version " + str(jsonVersion) + ". Please download the latest dumper to get the latest version (" + str(latestVersion) + "). Your version will be deprecated soon."
  else:
    return True, "Successfully updated " + game_label + "! You can now view it on the website."

# Function to generate a hash from timestamp, location, and engine
def generate_hash(timestamp, location, engine):
    data_to_hash = f"{timestamp}{location}{engine}"
    hash_object = hashlib.md5(data_to_hash.encode())
    return hash_object.hexdigest()[:8]

def check_added_files(added_files, config_files):
  engine, game_folder = added_files[0].split('/')[1:3]
  platform = file_platform(added_files)

  gameListData = json.loads(gameList)
  updateListData = json.loads(gameUpdates)
  starboardData = json.loads(starboard)

  game = find_game(gameListData, engine, game_folder)

  required_files, optional_files = ENGINE_FILES[engine]

  if game is None:
    required_files = required_files + ['image.jpg']
  else:
    optional_files = optional_files + ['image.jpg']

  all_allowed_files = required_files + optional_files

  if len(added_files) < len(required_files) or len(added_files) > len(all_allowed_files):
    st = "The amount of added files for a new game or platform must be " + str(len(required_files)) + " to " + str(len(all_allowed_files)) + " per commit. Required: " + ', '.join(required_files) + ". Optional: " + ', '.join(optional_files) + "."
    print(st)
    return False, st

  if game is None:
    platform_suffix = PLATFORM_SUFFIX.search(game_folder)

    if platform_suffix:
      st = "The game folder " + game_folder + " ends with a platform name. Put the files in Games/" + engine + "/" + game_folder[:platform_suffix.start()] + "/" + platform + "/ instead."
      print(st)
      return False, st

    for existing_game in gameListData["games"]:
      existing_folder = existing_game["platforms"][0]["location"].split('/')[0]

      if existing_game["engine"] == engine and normalize_name(game_folder) in (normalize_name(existing_game["name"]), normalize_name(existing_folder)):
        st = game_folder + " already exists as Games/" + engine + "/" + existing_folder + "/. Put your files in Games/" + engine + "/" + existing_folder + "/" + platform + "/ instead."
        print(st)
        return False, st

  files_no_path = [os.path.basename(file) for file in added_files]

  if not set(required_files).issubset(set(files_no_path)) or not set(files_no_path).issubset(set(all_allowed_files)):
    st = "The files added must include " + ', '.join(required_files) + " and may include " + ', '.join(optional_files) + "."
    print(st)
    return False, st

  bRes, sRes, config_binary_files, config_flags = check_config_files(config_files)
  if not bRes:
    print(sRes)
    return False, sRes
  
  updated_at = 0
  for file in added_files:
    if os.path.basename(file) == "image.jpg":
      continue
    f1 = get_content_by_name(file)
    if not is_valid_json(f1):
      st = "The file" + file + " is not a valid JSON file"
      print(st)
      return False, st
    
    print("checking " + file)
    
    _res, _str = check_for_malicious_code(f1)
    if _res:
      return False, _str
    print("file looks safe.")

    fileData = json.loads(f1) # Load once
    if updated_at == 0:
      updated_at = int(fileData.get('updated_at', 0))

    jsonVersion = fileData.get('version', 0)
    
    lowestVersion = 10201
    latestVersion = 10202
    doesntHaveLatestVersion = False

    if jsonVersion < lowestVersion:
      st = "File version too old. Please use the latest supported Dumper(s). Your Version: " + str(jsonVersion) + " Latest version: " + str(latestVersion)
      return False, st
    
    if jsonVersion != latestVersion:
        doesntHaveLatestVersion = True

  game_label = game_folder + " (" + platform + ")"

  platform_entry = {
    "platform": platform,
    "hash": generate_hash(updated_at, game_folder + "/" + platform, engine),
    "location": game_folder + "/" + platform,
    "uploaded": updated_at,
    "uploader": pr_uploader()
  }

  apply_config_flags(platform_entry, config_flags)

  new_update = {
    "type": "Added",
    "hash": platform_entry["hash"],
    "uploaded": platform_entry["uploaded"],
    "uploader": platform_entry["uploader"]
  }

  if game is None:
    gameListData["games"].append({"name": game_folder.replace('-', ' '), "engine": engine, "platforms": [platform_entry]})
  else:
    game["platforms"].append(platform_entry)

  updateListData["updates"].insert(0, new_update)

  for entry in starboardData:
    if entry['name'] == platform_entry["uploader"]['name']:
      entry['count'] += 1
      break
  else:
    starboardData.append(
      {'name': platform_entry["uploader"]['name'], 
       'count': 1, 
       'url': platform_entry["uploader"]['link'],
       'aurl': json.dumps(pr.user.avatar_url, ensure_ascii=False).replace("\"", "") 
       })

  # --- PREPARE FOR SINGLE COMMIT ---
  text_files_to_commit = {
      "Games/GameList.json": json.dumps(gameListData),
      "Recent/GameUpdates.json": json.dumps(updateListData),
      "Games/Starboard.json": json.dumps(starboardData)
  }

  binary_files_to_commit = {}
  for file in added_files:
      if os.path.basename(file) == "image.jpg":
          continue
      content = get_content_by_name(file)
      compressed_data = compress_string(content)
      binary_files_to_commit[file + ".gz"] = compressed_data

  platform_images = [file for file in added_files if os.path.basename(file) == "image.jpg" and file.count('/') == 4]
  game_has_image = game is not None or any(os.path.basename(file) == "image.jpg" and file.count('/') == 3 for file in added_files)

  if platform_images and not game_has_image:
    image = get_bytes_by_name(platform_images[0])
    binary_files_to_commit[game_image_path(platform_images[0])] = normalized_image(image) or image

  binary_files_to_commit.update(config_binary_files)

  commit_message = f"Add new game: {game_label}" if game is None else f"Add {platform} version of {game_folder}"
  
  if not commit_all_changes_at_once(commit_message, text_files_to_commit, binary_files_to_commit, added_files + config_files):
      return False, "Failed to create the commit. Please check the logs."

  if doesntHaveLatestVersion:
    return True, "Successfully added " + game_label + ", however the file(s) you uploaded are from generator version " + str(jsonVersion) + ". Please download the latest dumper to get the latest version (" + str(latestVersion) + "). Your version will be deprecated soon."
  else:
    return True, "Successfully added " + game_label + "! You can now view it on the website."
  

def main():
  added_files, modified_files, other_files = get_file_arrays()

  print("Added files:", added_files)
  print("Modified files:", modified_files)
  print("Other (disallowed) files:", other_files)

  # Auto-merge is only for game dump uploads. Anything that isn't a plain add
  # or modify (removed, renamed, copied, changed, unchanged) blocks merge.
  if other_files:
    statuses = ', '.join(sorted({status for _, status in other_files}))
    paths = ', '.join(sorted({path for path, _ in other_files}))
    env_comment(
      "failure",
      "This PR contains files with unsupported change types (" + statuses + "): " + paths +
      ". Auto-merge only accepts purely new game folders or purely updated game files."
    )
    return

  if not added_files and not modified_files:
    print("No game files detected; nothing to auto-merge.")
    env_comment("failure", "No game files detected in this PR; nothing to auto-merge.")
    return

  files_to_check = added_files + modified_files

  _bRes, _sRes = basic_check(files_to_check)
  if not _bRes:
    env_comment("failure", _sRes)
    return

  config_files = [file for file in files_to_check if is_config_file(file)]
  dump_files = [file for file in files_to_check if not is_config_file(file)]

  engine, game_folder = files_to_check[0].split('/')[1:3]
  game = find_game(json.loads(gameList), engine, game_folder)
  platform_exists = game is not None and find_platform(game, file_platform(files_to_check)) is not None

  if platform_exists and not dump_files:
    print("--- Running CONFIG files logic ---")
    bRes, sRes = check_config_only(config_files)
  elif not dump_files:
    env_comment("failure", "A UEDumper config can only be added to a platform that is on Dumpspace, or together with its dump files.")
    return
  elif platform_exists:
    print("--- Running CHANGE files logic ---")
    bRes, sRes = check_changed_files(dump_files, config_files)
  elif modified_files:
    env_comment("failure", "This PR modifies files of a game or platform that isn't in GameList.json.")
    return
  else:
    print("--- Running ADD files logic ---")
    bRes, sRes = check_added_files([file for file in added_files if not is_config_file(file)], config_files)

  # Safeguard: if the PR was amended while we were processing it, don't merge.
  pr.update()
  print(f"Current head SHA after processing: {pr.head.sha}")

  if pr.head.sha != start_sha:
    bRes = False
    sRes = "Pull request received changes while processing, merge aborted."

  env_comment("success" if bRes else "failure", sRes)

	
if __name__ == "__main__":
  main()
