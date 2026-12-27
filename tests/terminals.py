"""Run with Python 3.11+ from the repository root."""
import re
import tomllib
from pathlib import Path

names = "black red green yellow blue magenta cyan white".split()
scheme = Path("colors/nebula_drift_rosette.vim").read_text()
for mode in ("dark", "light"):
    with Path(f"terminals/alacritty/rosette-{mode}.toml").open("rb") as stream:
        colors = tomllib.load(stream)["colors"]
    lines = Path(f"terminals/kitty/rosette-{mode}.conf").read_text().splitlines()
    kitty = dict(line.split() for line in lines if line and not line.startswith("#"))
    block = scheme.split(f"let s:{mode} = {{")[1].split("}")[0]
    palette = dict(re.findall(r"'(\w+)': \['(#[0-9A-F]{6})'", block))
    for section, key, option, role in [
        ("primary", "background", "background", "void"),
        ("primary", "foreground", "foreground", "text"),
        ("selection", "text", "selection_foreground", "bright"),
        ("selection", "background", "selection_background", "selected"),
        ("cursor", "cursor", "cursor", "bright"),
        ("cursor", "text", "cursor_text_color", "void"),
    ]:
        assert colors[section][key] == kitty[option] == palette[role], (mode, option)
    for i in range(16):
        value = colors["normal" if i < 8 else "bright"][names[i % 8]]
        assert re.fullmatch("#[0-9A-F]{6}", value) and value == kitty[f"color{i}"], (mode, i)
    print(f"Verified {mode} terminal profiles")
