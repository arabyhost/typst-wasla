#!/bin/bash
# Runs every test with the `typst` of this computer. Needs Python with pypdf for the links.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp -d)
typst --version
python3 tests/make_names.py
typst compile --root . tests/cases.typ "$out/cases.pdf"
typst compile --root . tests/links.typ "$out/links.pdf"
python3 tests/pdflinks.py "$out/links.pdf" tests/links.txt
echo "--- what must stop with an error"
while IFS=$'\t' read -r call reason; do
  printf '#import "/src/lib.typ": *\n#%s\n' "$call" > tests/wrong.typ
  if typst compile --root . tests/wrong.typ "$out/wrong.pdf" 2> "$out/wrong.log"; then
    echo "no error: $call"; exit 1
  fi
  grep -qF -- "$reason" "$out/wrong.log" || { echo "another error: $call"; cat "$out/wrong.log"; exit 1; }
  echo "stops: $call"
done < tests/wrong.txt
rm -f tests/wrong.typ
echo "all tests passed"
