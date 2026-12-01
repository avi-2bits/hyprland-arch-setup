#!/usr/bin/env bash
set -euo pipefail

SOURCE="$HOME/.config"
BACKUP="$HOME/Backup/.config"
REPO="$HOME/Backup"

CONFIGS=(
    foot
    gtklock
    hypr
    kew
    mango
    matugen
    nvim
    nwg-look
    ranger
    rofi
    scripts
    swayidle
    waybar
    themes
)

mkdir -p "$BACKUP"

for dir in "${CONFIGS[@]}"; do
    if [[ -d "$SOURCE/$dir" ]]; then
        rsync -a --delete "$SOURCE/$dir/" "$BACKUP/$dir/"
    fi
done

rsync -a "$HOME/.zshrc" "$BACKUP/.zshrc"

cd "$REPO"

if [[ -n "$(git status --porcelain)" ]]; then
    git add -A
    git commit -m "Backup $(date +%F)"
    git push
else
    echo "Nothing to backup."
fi
