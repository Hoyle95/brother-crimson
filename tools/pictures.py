import sys
from pathlib import Path
from PIL import Image

for raw in Path(sys.argv[1]).glob("*.bgra"):
    Image.frombytes("RGBA", (880, 690), raw.read_bytes(), "raw", "BGRA").convert("RGB").save(raw.with_suffix(".png"))
    raw.unlink()
