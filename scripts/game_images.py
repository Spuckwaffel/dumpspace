import io

from PIL import Image, ImageFilter

MAX_WIDTH = 640
QUALITY = 85
KEEP_BYTES = 150000
RATIO = 460 / 215
RATIO_TOLERANCE = 0.03
FILLED_SIZE = (MAX_WIDTH, round(MAX_WIDTH / RATIO))
CROP_EDGE_PENALTY = 0.5
CROP_EDGE_BAND = 6


def best_crop_offset(profile, window):
  prefix = [0]

  for value in profile: prefix.append(prefix[-1] + value)

  def band_average(row):
    start = max(0, row - CROP_EDGE_BAND)
    end = min(len(profile), row + CROP_EDGE_BAND)

    return (prefix[end] - prefix[start]) / max(1, end - start)

  center = (len(profile) - window) / 2
  best_offset = None
  best_key = None

  for offset in range(len(profile) - window + 1):
    detail = prefix[offset + window] - prefix[offset]
    edge_cut = band_average(offset) + band_average(offset + window)
    key = (detail - CROP_EDGE_PENALTY * window * edge_cut, -abs(offset - center))

    if best_key is None or key > best_key:
      best_key = key
      best_offset = offset

  return best_offset


def filled_image(image):
  canvas_width, canvas_height = FILLED_SIZE

  scale = max(canvas_width / image.width, canvas_height / image.height)
  resized_size = (max(canvas_width, round(image.width * scale)), max(canvas_height, round(image.height * scale)))
  resized = image.resize(resized_size, Image.LANCZOS)

  detail = resized.convert('L').filter(ImageFilter.FIND_EDGES)

  if resized.height > canvas_height:
    rows = list(detail.resize((1, resized.height), Image.BOX).tobytes())
    top = best_crop_offset(rows, canvas_height)

    return resized.crop((0, top, canvas_width, top + canvas_height))

  columns = list(detail.resize((resized.width, 1), Image.BOX).tobytes())
  left = best_crop_offset(columns, canvas_width)

  return resized.crop((left, 0, left + canvas_width, canvas_height))


def normalized_image(data):
  image = Image.open(io.BytesIO(data))

  has_thumbnail_shape = abs(image.width / image.height - RATIO) / RATIO <= RATIO_TOLERANCE

  if image.format == 'JPEG' and has_thumbnail_shape and image.width <= MAX_WIDTH and len(data) <= KEEP_BYTES:
    return None

  image = image.convert('RGB')

  if not has_thumbnail_shape:
    image = filled_image(image)
  elif image.width > MAX_WIDTH:
    image = image.resize((MAX_WIDTH, round(image.height * MAX_WIDTH / image.width)), Image.LANCZOS)

  output = io.BytesIO()
  image.save(output, 'JPEG', quality=QUALITY, optimize=True, progressive=True)

  return output.getvalue()
