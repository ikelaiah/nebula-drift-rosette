"""Compare isolated GVim captures against the reviewed README screenshots."""
import sys
from itertools import product
from pathlib import Path

from PIL import Image, ImageChops


def compare(reference, capture):
    with Image.open(reference) as image:
        expected = image.convert("RGB")
    with Image.open(capture) as image:
        actual = image.convert("RGB")
    if actual.size != expected.size:
        return f"expected {expected.size}, got {actual.size}"
    diff = ImageChops.difference(expected, actual)
    red, green, blue = diff.split()
    delta = ImageChops.lighter(red, ImageChops.lighter(green, blue))
    # Ignore minor anti-aliasing shifts, but flag a changed token or cursor.
    changed = sum(delta.histogram()[13:])
    print(f"{capture}: {changed} pixels differ by more than 12 levels")
    if changed > 32:
        diff.save(capture.with_suffix(".diff.png"))
        return f"{changed} changed pixels"


if __name__ == "__main__":
    errors = []
    for mode in ("dark", "light"):
        for ext, suffix in product(("py", "sql", "lua", "ini"), ("", "-hc")):
            path = Path(mode) / f"{ext}{suffix}.png"
            error = compare(Path("assets") / path, Path(sys.argv[1]) / path)
            if error:
                errors.append(f"{path}: {error}")
    if errors:
        sys.exit("\n".join(errors))
