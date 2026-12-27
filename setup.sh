#l!/bin/bash

backup="$HOME/Backup-hyprland/backup-$(date +%Y%m%d_%H%M%S)/"

echo "Creating backup directory in home directory..."
mkdir -p "$backup" 2>/dev/null

echo "Backing up your config files.."
mv ~/.config/hypr/ "$backup" 2>/dev/null
mv ~/.config/kitty/ "$backup" 2>/dev/null
mv ~/.config/nvim/ "$backup" 2>/dev/null
mv ~/.config/rofi/ "$backup" 2>/dev/null
mv ~/.config/tmux/ "$backup" 2>/dev/null
mv ~/.config/waybar/ "$backup" 2>/dev/null

echo "Installing vodka-hyprland"

echo "Creating symlinks to .config/"
ln -sfnv ~/vodka/.config/hypr/ ~/.config/
ln -sfnv ~/vodka/.config/kitty/ ~/.config/
ln -sfnv ~/vodka/.config/nvim/ ~/.config/
ln -sfnv ~/vodka/.config/rofi/ ~/.config/
ln -sfnv ~/vodka/.config/tmux/ ~/.config/
ln -sfnv ~/vodka/.config/waybar/ ~/.config/


