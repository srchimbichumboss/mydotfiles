#!/bin/bash
IMGDIR="$HOME/.ascii_images"
IMAGES=("$IMGDIR"/*.{jpg,jpeg,png,JPG,PNG})

VALID=()
for f in "${IMAGES[@]}"; do
  [[ -f "$f" ]] && VALID+=("$f")
done

[[ ${#VALID[@]} -eq 0 ]] && exit 0

IMG="${VALID[RANDOM % ${#VALID[@]}]}"
COLS=$(tput cols 2>/dev/null || echo 120)

chafa \
  --size="${COLS}x48" \
  --symbols braille+block+border+extra+wedge+hhalf+vhalf \
  --color-space din99d \
  --dither ordered \
  --colors 256 \
  --stretch \
  "$IMG"
