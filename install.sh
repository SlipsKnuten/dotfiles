#!/bin/bash

# Install packages
sudo pacman -S --needed - < pacman-packages.txt

# Install yay if needed
if ! command -v yay &> /dev/null; then
    git clone https://aur.archlinux.org/yay.git
    cd yay && makepkg -si --noconfirm && cd .. && rm -rf yay
fi

# Install AUR packages
yay -S --needed --noconfirm - < packages.txt

# Set locale
sudo sed -i 's/#en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
sudo locale-gen
sudo localectl set-locale LANG=en_US.UTF-8

# Backup existing configs if they exist
if [ -d ~/.config/hypr ] || [ -d ~/.config/waybar ] || [ -d ~/.config/nvim ] || [ -d ~/.config/ghostty ] || [ -d ~/.config/gtk-3.0 ]; then
    echo "Backing up existing configs to ~/config-backup-$(date +%Y%m%d-%H%M%S)..."
    mkdir -p ~/config-backup-$(date +%Y%m%d-%H%M%S)
    [ -d ~/.config/hypr ] && cp -r ~/.config/hypr ~/config-backup-$(date +%Y%m%d-%H%M%S)/
    [ -d ~/.config/waybar ] && cp -r ~/.config/waybar ~/config-backup-$(date +%Y%m%d-%H%M%S)/
    [ -d ~/.config/nvim ] && cp -r ~/.config/nvim ~/config-backup-$(date +%Y%m%d-%H%M%S)/
    [ -d ~/.config/ghostty ] && cp -r ~/.config/ghostty ~/config-backup-$(date +%Y%m%d-%H%M%S)/
    [ -d ~/.config/gtk-3.0 ] && cp -r ~/.config/gtk-3.0 ~/config-backup-$(date +%Y%m%d-%H%M%S)/
    [ -d ~/.config/gtk-4.0 ] && cp -r ~/.config/gtk-4.0 ~/config-backup-$(date +%Y%m%d-%H%M%S)/
fi

# Remove existing configs to avoid stow conflicts
rm -rf ~/.config/hypr ~/.config/waybar ~/.config/nvim ~/.config/ghostty ~/.config/gtk-3.0 ~/.config/gtk-4.0 ~/.zshrc ~/.tmux.conf

# Stow dotfiles
stow hypr waybar nvim zsh tmux ghostty gtk

echo "Installation complete! Please restart Hyprland (hyprctl dispatch exit)"
