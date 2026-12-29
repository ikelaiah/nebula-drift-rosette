#!/bin/sh
set -eu
root=${ROSETTE_NODE_MODULES:-tests/integration/node_modules}
out=$(mktemp -d)
trap 'rm -f "$out/python.so" "$out/javascript.so"; rmdir "$out"' EXIT
for lang in python javascript; do
  src="$root/tree-sitter-$lang/src"
  cc -fPIC -shared -O2 -I"$src" "$src/parser.c" "$src/scanner.c" -o "$out/$lang.so"
done
ROSETTE_PARSERS="$out" ROSETTE_NODE_MODULES="$root" nvim --headless -u NONE -i NONE -l tests/integration/parsers.lua
