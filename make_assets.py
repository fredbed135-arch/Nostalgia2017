"""Creates the app icon and launch color so no binary files are needed in the repo."""
import json, math, os, struct, zlib

root = "Assets.xcassets"
icon_dir = os.path.join(root, "AppIcon.appiconset")
color_dir = os.path.join(root, "LaunchBlue.colorset")
os.makedirs(icon_dir, exist_ok=True)
os.makedirs(color_dir, exist_ok=True)

info = {"author": "xcode", "version": 1}
json.dump({"info": info}, open(os.path.join(root, "Contents.json"), "w"))
json.dump({"images": [{"filename": "icon.png", "idiom": "universal",
                       "platform": "ios", "size": "1024x1024"}], "info": info},
          open(os.path.join(icon_dir, "Contents.json"), "w"))
json.dump({"colors": [{"color": {"color-space": "srgb", "components":
           {"red": "0.000", "green": "0.455", "blue": "0.753", "alpha": "1.000"}},
           "idiom": "universal"}], "info": info},
          open(os.path.join(color_dir, "Contents.json"), "w"))

N = 1024
ca, sa = math.cos(math.radians(15)), math.sin(math.radians(15))
rows = []
for y in range(N):
    t = y / (N - 1)
    bg = (0, int(162 - 48 * t), int(255 - 67 * t))
    row = bytearray([0])
    for x in range(N):
        dx, dy = x - N / 2, y - N / 2
        rx, ry = dx * ca + dy * sa, -dx * sa + dy * ca
        if abs(rx) <= 300 and abs(ry) <= 300:
            c = (0, 116, 189) if abs(rx) <= 110 and abs(ry) <= 110 else (255, 255, 255)
        else:
            c = bg
        row += bytes(c)
    rows.append(bytes(row))

def chunk(tag, data):
    body = tag + data
    return struct.pack(">I", len(data)) + body + struct.pack(">I", zlib.crc32(body) & 0xFFFFFFFF)

png = (b"\x89PNG\r\n\x1a\n"
       + chunk(b"IHDR", struct.pack(">IIBBBBB", N, N, 8, 2, 0, 0, 0))
       + chunk(b"IDAT", zlib.compress(b"".join(rows), 9))
       + chunk(b"IEND", b""))
open(os.path.join(icon_dir, "icon.png"), "wb").write(png)
print("assets written")
