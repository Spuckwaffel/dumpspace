# Dumpspace

The game dumps behind [dumpspace.spuckwaffel.com](https://dumpspace.spuckwaffel.com): classes, structs, functions, enums, offsets and interfaces for hundreds of games, uploaded by the community.

This repository only holds the game uploads and the bot that checks them. The website lives in [Spuckwaffel/dumpspace-website](https://github.com/Spuckwaffel/dumpspace-website) and reads its data straight from this repository.

## Supported engines

| Engine folder | Engine |
|---|---|
| `Unreal-Engine-5` | Unreal Engine 5 |
| `Unreal-Engine-4` | Unreal Engine 4 |
| `Unreal-Engine-3` | Unreal Engine 3 |
| `Unity-Engine` | Unity |
| `Source-Engine` | Source |

## Folder layout

Every game has one folder with a folder per platform it was dumped from, and one thumbnail next to them:

```
Games/<engine>/<game-name>/
├── image.jpg
├── Steam/
│   ├── ClassesInfo.json
│   ├── EnumsInfo.json
│   ├── OffsetsInfo.json
│   ├── StructsInfo.json
│   ├── FunctionsInfo.json
│   ├── UEDumper.toml (optional)
│   └── UEDumper.lua (optional)
└── Epic/
    └── ...
```

The platform folder is where the game was dumped from:

| Platform folder | Use it for |
|---|---|
| `Steam` | Steam |
| `Epic` | Epic Games Store |
| `Xbox` | Xbox app, Game Pass and the Microsoft Store |
| `Official` | The game's own launcher |
| `Android` | Android |
| `iOS` | iOS |

## Adding your game

Watch the video [here](https://youtu.be/urUdnCld1rY) or follow the steps below.

1. Fork this repository so you can open a pull request with your files.
2. Generate the Dumpspace JSON files with [UEDumper](https://github.com/Spuckwaffel/UEDumper) or the [Dumpspace Gen library](https://github.com/Spuckwaffel/Dumpspace-Gen). The files need generator version 10201 or newer.
3. Put the files in `Games/<engine>/<game-name>/<platform>/`.
   - `<game-name>` is the game's name with `-` instead of spaces, for example `Counter Strike` → `Counter-Strike`. Don't put the platform in the name (`Palworld/Xbox`, not `Palworld-Gamepass/Xbox`), and if the game already exists, use its existing folder.
   - Folder and file names must work on Windows: no `<>:"\|?*`, and no name ending in a space or a dot.
4. Include the files your engine needs:

   | Engine | Required | Optional |
   |---|---|---|
   | Unreal Engine, Unity | `ClassesInfo.json`, `EnumsInfo.json`, `OffsetsInfo.json`, `StructsInfo.json` | `FunctionsInfo.json` |
   | Source | `ClassesInfo.json`, `OffsetsInfo.json`, `InterfacesInfo.json` | `StructsInfo.json`, `EnumsInfo.json`, `FunctionsInfo.json` |

5. A new game also needs an `image.jpg` thumbnail in `Games/<engine>/<game-name>/`, next to the platform folders. Use an image related to the game; the Steam store header (460×215) fits best. If you put it in the platform folder instead, the bot moves it to the game folder. The bot also shrinks images and crops them to the thumbnail shape.
6. Commit the files and open a pull request. One pull request adds or updates **one platform of one game** and contains nothing else. If you followed these steps, the bot checks the files and merges the pull request automatically.

## Updating your game

Replace the JSON files in the game's platform folder and open a pull request with only those files. The image stays as it is; an update can't replace it.

To add another platform to a game that already exists, add the JSON files in a new platform folder of the existing game. The image is already there, so you don't need one.

The website can take up to 5 minutes to show your changes because of caching.

## Sharing a UEDumper config

You can share the UEDumper engine config of a platform so others can dump the game and use the live editor themselves. Put it in the platform folder next to the JSON files:

- `UEDumper.toml`: the engine config UEDumper saves as `Configs/<game executable>.toml`.
- `UEDumper.lua`: the decryption script the config's `[Decryption] Script` points to, if the game needs one.

Both files are optional. Include them in the pull request that adds or updates the platform, or send them on their own for a platform that is already on Dumpspace; a pull request with only config files doesn't count as a game update. They have to be UTF-8 text up to 256 KB without links, and `UEDumper.toml` has to contain `[Engine] Version`. The game page then shows a Config button to view and download them.

## Using the data

All files can be read directly from GitHub, for example:

```
https://raw.githubusercontent.com/Spuckwaffel/dumpspace/refs/heads/main/Games/GameList.json
```

- `Games/GameList.json` lists every game with its engine and platforms. Each platform has its own `hash`, which identifies that dump on the website and in the [Dumpspace API](https://github.com/Spuckwaffel/Dumpspace-API), and a `location` relative to the engine folder, such as `Palworld/Xbox`.
- Each platform folder holds the uploaded JSON files and a gzipped `.json.gz` copy of each, which the website loads. A platform with `"config": true` or `"decryption": true` in `GameList.json` also has `UEDumper.toml.gz` or `UEDumper.lua.gz`.
- `Recent/GameUpdates.json` lists every upload, newest first, and `Games/Starboard.json` counts uploads per contributor.

## Contributing

Changes to the website go to [Spuckwaffel/dumpspace-website](https://github.com/Spuckwaffel/dumpspace-website). This repository only accepts game uploads.

## Special thanks

Special thanks to Blue fire for countless tips while I made the first version of the website.

Join the Discord for more info and questions [here](https://discord.gg/XZAqYVhpjm).
