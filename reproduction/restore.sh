#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p data/derived/birbhum
for letter in a b c d; do
  name="womenpolicymakers_part$letter.dta"
  file="data/derived/birbhum/$name"
  if [ ! -e "$file" ]; then
    curl -fsSL "https://raw.githubusercontent.com/in-rolls/quota_spending/8f869d5ebf912b89e56335734f69582228b14313/data/c_d_rep/$name" -o "$file.part"
    mv "$file.part" "$file"
  fi
done
shasum -a 256 -c reproduction/sources.sha256
