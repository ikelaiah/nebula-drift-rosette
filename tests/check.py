"""Run the Nebula Drift baseline from a checkout with Python 3.11+."""
import argparse
import os
from pathlib import Path
import subprocess
import sys
import tempfile


def run(*args, **env):
    print("+", *args, flush=True)
    subprocess.run(args, check=True, env={**os.environ, **env})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--nvim-only", action="store_true", help="for Windows and macOS CI")
    args = parser.parse_args()
    os.chdir(Path(__file__).resolve().parents[1])
    if not __debug__:
        sys.exit("Assertions must be enabled for the test suite")
    python = sys.executable
    rosette = Path("colors/nebula_drift_rosette.vim").exists()
    if rosette:
        run(python, "scripts/generate.py", "--check")
        run(python, "tests/terminals.py")
    else:
        run(python, "tests/contrast.py")
        run(python, "tests/integration/terminals.py")
    editors = [["nvim", "--headless", "-u", "NONE"]]
    if not args.nvim_only:
        editors.insert(0, ["vim", "-Nu", "NONE", "-es"])
    with tempfile.TemporaryDirectory() as tmp:
        for editor in editors:
            report = str(Path(tmp) / (editor[0] + ".json"))
            for test in ("smoke", "help"):
                run(*editor, "-n", "-i", "NONE", "-S", f"tests/{test}.vim",
                    ROSETTE_REPORT=report)
            if rosette:
                run(python, "tests/contrast.py", report)
    run("nvim", "--headless", "-u", "NONE", "-i", "NONE", "-l", "tests/highlights.lua")
    if not rosette:
        for test in ("terminal", "completion"):
            run("nvim", "--headless", "-u", "NONE", "-i", "NONE", "-l", f"tests/{test}.lua")


if __name__ == "__main__":
    main()
