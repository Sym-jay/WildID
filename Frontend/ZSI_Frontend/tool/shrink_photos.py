"""Shrink species photos for the app: longest side <= LIMIT px.
JPEGs are re-encoded (quality 85); PNG cut-outs stay PNG with their transparency."""
import io, os, sys
from PIL import Image, ImageOps
# Usage: python tool/shrink_photos.py assets/species_images 1600 write
src, limit, write = sys.argv[1], int(sys.argv[2]), len(sys.argv) > 3
before = after = 0
for name in sorted(os.listdir(src)):
    path = os.path.join(src, name)
    raw = open(path, 'rb').read()
    before += len(raw)
    after += len(raw)
    im = Image.open(io.BytesIO(raw))
    fmt = im.format
    im = ImageOps.exif_transpose(im)
    if fmt == 'JPEG':
        im = im.convert('RGB')
    elif im.mode == 'P':
        im = im.convert('RGBA')
    if max(im.size) <= limit:
        continue  # re-encoding alone costs quality for little gain
    im.thumbnail((limit, limit), Image.LANCZOS)
    buf = io.BytesIO()
    if fmt == 'JPEG':
        im.save(buf, 'JPEG', quality=85, optimize=True, progressive=True)
    else:
        im.save(buf, 'PNG', optimize=True)
    out = buf.getvalue() if len(buf.getvalue()) < len(raw) * 0.9 else raw
    after += len(out) - len(raw)
    if write and out is not raw:
        open(path, 'wb').write(out)
        print(f'  {name}: {len(raw)//1000} -> {len(out)//1000} kB')
print(f'limit {limit}: {before/1e6:.1f} MB -> {after/1e6:.1f} MB')
