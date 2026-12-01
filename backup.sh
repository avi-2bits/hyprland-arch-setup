#!/usr/bin/env bash
set -euo pipefail

SOURCE="$HOME/.config"
BACKUP="$HOME/Backup/.config"

CONFIGS=(
    foot gtklock hypr kew mango matugen nvim nwg-look
    ranger rofi scripts swayidle waybar themes
)

mkdir -p "$BACKUP"

echo "Changes to be made:"

for dir in "${CONFIGS[@]}"; do
    [[ -d "$SOURCE/$dir" ]] || continue
    rsync -ani --delete "$SOURCE/$dir/" "$BACKUP/$dir/"
done

rsync -ani "$HOME/.zshrc" "$HOME/Backup/.zshrc"

echo
read -rp "Apply these changes? [y/N] " confirm

[[ "$confirm" =~ ^[Yy]$ ]] || {
    echo "Cancelled. Nothing synced."
    exit 0
}

for dir in "${CONFIGS[@]}"; do
    [[ -d "$SOURCE/$dir" ]] || continue
    rsync -ai --delete "$SOURCE/$dir/" "$BACKUP/$dir/"
done

rsync -ai "$HOME/.zshrc" "$HOME/Backup/.zshrc"

echo "Backup complete."
