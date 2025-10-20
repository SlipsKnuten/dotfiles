# Dotfiles

Personal configuration files for Arch Linux with Hyprland.

## Quick Setup

```bash
git clone git@github.com:SlipsKnuten/dotfiles.git
cd dotfiles
./install.sh
```

The install script will:
1. Install required packages from `pacman-packages.txt`
2. Install yay (AUR helper) if not already installed
3. Install AUR packages from `packages.txt`
4. Set Swedish locale (sv_SE.UTF-8)
5. Use GNU Stow to symlink all configurations

## What's Included

- **Hyprland** - Wayland compositor with dual monitor support (4K + vertical 2K)
- **Waybar** - Status bar
- **Neovim** - Text editor
- **Zsh** - Shell configuration
- **Tmux** - Terminal multiplexer
- **Ghostty** - Terminal emulator

## Post-Installation

After running the install script, restart Hyprland:
```bash
hyprctl dispatch exit  # then log back in
```

## Troubleshooting

### Stow Conflicts

If stow reports conflicts with existing configs:
```bash
# Backup existing configs
mkdir -p ~/config-backup
cp -r ~/.config/hypr ~/config-backup/

# Remove conflicting configs and re-run install
rm -rf ~/.config/hypr
cd ~/dotfiles
stow hypr
```
