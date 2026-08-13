#!/bin/bash
FILES=(~/.ascii_art/*.txt)
VALID=()
for f in "${FILES[@]}"; do
  [[ -f "$f" ]] && VALID+=("$f")
done
[[ ${#VALID[@]} -eq 0 ]] && exit 0
cat "${VALID[RANDOM % ${#VALID[@]}]}"
