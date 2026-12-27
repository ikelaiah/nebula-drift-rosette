"""Check the active editor's true-colour highlights against their backgrounds."""
import json
import sys
from pathlib import Path


def luminance(value):
    rgb = [n / 255 for n in bytes.fromhex(value[1:])]
    linear = [n / 12.92 if n <= 0.04045 else ((n + .055) / 1.055) ** 2.4 for n in rgb]
    return sum(c * w for c, w in zip(linear, (0.2126, 0.7152, 0.0722)))


def contrast(fg, bg):
    lo, hi = sorted(map(luminance, [fg, bg]))
    return (hi + .05) / (lo + .05)


reports = json.loads(Path(sys.argv[1]).read_text())
assert set(reports) == {"dark", "light"}
for mode, groups in reports.items():
    print(mode)
    background = groups["Normal"][1]
    errors = []
    for group, (fg, bg) in groups.items():
        if not fg.startswith("#") or group == "VertSplit":
            continue  # Background-only groups and decorative separators.
        ratio = contrast(fg, bg if bg.startswith("#") else background)
        if ratio < 4.5:
            errors.append(f"{group}: {ratio:.2f}:1")
    for base, names in {
        "Identifier": "phpVariable goVar shVariable ps1Variable scssVariable rustMacroVariable",
        "Operator": "sqlOperator cppOperator pythonOperator javaOperator phpOperator",
        "Function": "sqlFunction jsFuncCall goFunction vimFunction schemeFunc",
        "Type": "sqlType javaType rustType goType cType cppType",
        "Symbol": "lispSymbol schemeSymbol pascalSymbol",
    }.items():
        for name in names.split():
            if groups[base][0] != groups[name][0]:
                errors.append(f"{name} should match {base}")
    if errors:
        sys.exit("\n".join(errors))
    print(f"Checked {len(groups)} highlight groups")
