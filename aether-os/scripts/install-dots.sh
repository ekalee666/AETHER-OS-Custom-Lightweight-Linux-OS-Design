#!/usr/bin/env bash
# ==============================================================================
# 🌌 AetherOS - Quick Test & Configuration Installer
# Installs AetherOS Glassmorphism configurations into ~/.config
# ==============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_DIR="$HOME/.config"

echo "======================================================"
echo "    🌌 Installing AetherOS Desktop Configurations     "
echo "======================================================"

# Backup existing configs if they exist
BACKUP_DIR="$HOME/.config/aether_backup_$(date +%Y%m%d_%H%M%S)"
echo "[*] Backing up existing configurations to $BACKUP_DIR..."
mkdir -p "$BACKUP_DIR"

for app in hypr waybar swaync rofi kitty swayosd gtk-3.0 gtk-4.0 swaylock; do
    if [ -d "$CONFIG_DIR/$app" ]; then
        mv "$CONFIG_DIR/$app" "$BACKUP_DIR/"
    fi
done

# Copy new AetherOS configurations
echo "[*] Deploying AetherOS Glassmorphism dotfiles..."
mkdir -p "$CONFIG_DIR"
cp -r "$SCRIPT_DIR/config/"* "$CONFIG_DIR/"

echo "[*] Verifying permissions..."
chmod +x "$CONFIG_DIR/hypr/hyprland.conf" 2>/dev/null || true

echo "======================================================"
echo " [✓] Installation complete!"
echo " Log out and log back in, or launch Hyprland to experience AetherOS."
echo "======================================================"
