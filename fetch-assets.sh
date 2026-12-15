#!/bin/sh
# Downloads the two site photos from the live site when they are not in the repo yet.
set -e
mkdir -p assets
for f in mohamed-yasser.jpg og.jpg; do
  if [ ! -f "assets/$f" ]; then
    curl -fsSL -o "assets/$f" "https://mohamed-yasser.vercel.app/assets/$f"
  fi
done
