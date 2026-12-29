"""Generate the embedded Vim palettes and eight standalone terminal profiles."""
import argparse
import json
import re
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NAMES = "black red green yellow blue magenta cyan white".split()


def terminals(mode, rgb, ansi):
    stem = f"rosette-{mode}"
    alacritty = {
        "primary": dict(background=rgb["void"], foreground=rgb["text"]),
        "cursor": dict(text=rgb["void"], cursor=rgb["bright"]),
        "selection": dict(text=rgb["bright"], background=rgb["selected"]),
        "normal": dict(zip(NAMES, ansi[:8], strict=True)),
        "bright": dict(zip(NAMES, ansi[8:], strict=True)),
    }
    lines = [f"# Nebula Drift: Rosette {mode} — Alacritty 0.13+"]
    for section, entries in alacritty.items():
        lines.extend(["", f"[colors.{section}]"])
        lines.extend(f'{k} = "{v}"' for k, v in entries.items())
    yield f"alacritty/{stem}.toml", "\n".join(lines) + "\n"

    kitty = {
        **alacritty["primary"], "cursor": rgb["bright"], "cursor_text_color": rgb["void"],
        "selection_foreground": rgb["bright"], "selection_background": rgb["selected"],
        "url_color": rgb["blue"], "active_border_color": rgb["violet"],
        "inactive_border_color": rgb["edge"], "active_tab_background": rgb["selected"],
        "active_tab_foreground": rgb["bright"], "inactive_tab_background": rgb["panel"],
        "inactive_tab_foreground": rgb["text"],
    }
    lines = [f"# Nebula Drift: Rosette {mode} — kitty"]
    lines.extend(f"{k} {v}" for k, v in kitty.items())
    lines.append("")
    lines.extend(f"color{i} {v}" for i, v in enumerate(ansi))
    yield f"kitty/{stem}.conf", "\n".join(lines) + "\n"

    mintty = dict(ForegroundColour=rgb["text"], BackgroundColour=rgb["void"],
                  CursorColour=rgb["bright"], HighlightBackgroundColour=rgb["selected"],
                  HighlightForegroundColour=rgb["bright"])
    windows = dict(name=f"Rosette {mode.title()}", foreground=rgb["text"],
                   background=rgb["void"], cursorColor=rgb["bright"],
                   selectionBackground=rgb["selected"])
    for i, value in enumerate(ansi):
        name = NAMES[i % 8]
        mintty[("Bold" if i >= 8 else "") + name.title()] = value
        windows["bright" + name.title() if i >= 8 else name] = value
    lines = [key + "=" + ",".join(map(str, bytes.fromhex(value[1:])))
             for key, value in mintty.items()]
    yield f"mintty/{stem}.minttyrc", "\n".join(lines) + "\n"
    yield f"windows-terminal/{stem}.json", json.dumps(windows, indent=2) + "\n"


def vim_palette(name, roles):
    lines = [f"let s:{name} = {{"]
    for key, (colour, index) in roles.items():
        if not re.fullmatch(r"#[0-9A-F]{6}", colour) or not 16 <= index <= 255:
            raise ValueError(f"Invalid {name} role {key}")
        lines.append(f"      \\ '{key}': ['{colour}', {index}],")
    lines.append("      \\ }")
    return "\n".join(lines)


def generate():
    data = tomllib.loads((ROOT / "palette.toml").read_text())
    vim = ROOT / "colors/nebula_drift_rosette.vim"
    source = vim.read_text()
    blocks = []
    for mode in ("dark", "light"):
        roles = data[mode]
        slots = roles.pop("ansi")
        enhanced = roles.pop("high_contrast")
        if enhanced.keys() - roles.keys():
            raise ValueError(f"Unknown high-contrast roles in {mode}")
        blocks.extend([vim_palette(mode, roles), vim_palette(mode + "_hc", enhanced)])
        rgb = {key: pair[0] for key, pair in roles.items()}
        ansi = []
        for row in ("normal", "bright"):
            if len(slots[row]) != 8:
                raise ValueError(f"Expected eight {mode} {row} slots")
            ansi.extend(slots[row])
        blocks.append(f"let s:{mode}_ansi = {ansi!r}")
        resolved = [v if re.fullmatch(r"#[0-9A-F]{6}", v) else rgb[v] for v in ansi]
        for path, content in terminals(mode, rgb, resolved):
            yield ROOT / "terminals" / path, content
    start = source.index("let s:dark = {")
    end = source.index('" End generated palettes', start)
    yield vim, source[:start] + "\n\n".join(blocks) + "\n" + source[end:]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="fail on stale output")
    args = parser.parse_args()
    stale = []
    for path, content in generate():
        if args.check:
            if not path.exists() or path.read_text() != content:
                stale.append(str(path.relative_to(ROOT)))
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content)
    if stale:
        raise SystemExit("Run python3 scripts/generate.py to refresh " + ", ".join(stale))
