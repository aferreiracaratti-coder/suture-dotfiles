#!/usr/bin/env bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

echo "Suture Dotfiles"
echo "Repo: $DOTFILES_DIR"
echo

mkdir -p "$CONFIG_DIR"
mkdir -p "$BACKUP_DIR"

link_config() {
    name="$1"

    source="$DOTFILES_DIR/.config/$name"
    target="$CONFIG_DIR/$name"

    if [ ! -e "$source" ]; then
        echo "⚠ No existe $source"
        return
    fi

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "Backup de $target"
        mv "$target" "$BACKUP_DIR/"
    fi

    echo "Enlazando $name"
    ln -s "$source" "$target"
}

link_config hypr
link_config kitty
link_config fish
link_config noctalia

# Starship es un archivo, no una carpeta
if [ -f "$DOTFILES_DIR/.config/starship.toml" ]; then

    if [ -e "$CONFIG_DIR/starship.toml" ] || [ -L "$CONFIG_DIR/starship.toml" ]; then
        mv "$CONFIG_DIR/starship.toml" "$BACKUP_DIR/"
    fi

    ln -s \
        "$DOTFILES_DIR/.config/starship.toml" \
        "$CONFIG_DIR/starship.toml"

    echo "Enlazando starship.toml"
fi

echo
echo "✓ Dotfiles instalados"
echo "Backup: $BACKUP_DIR"
echo
echo "Cerrá sesión o reiniciá Hyprland para aplicar todo."
