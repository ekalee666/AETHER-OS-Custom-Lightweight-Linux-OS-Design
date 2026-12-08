#!/usr/bin/env bash
# ==============================================================================
# 🌌 AetherOS - ISO Build Script
# Automates compiling a bootable live AetherOS ISO using archiso
# ==============================================================================

set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK_DIR="/tmp/aether-iso-work"
OUT_DIR="$PROJECT_ROOT/out"
PROFILE_DIR="$PROJECT_ROOT/iso"

echo "======================================================"
echo "          🌌 Building AetherOS Live ISO               "
echo "======================================================"

# Check for root privileges
if [ "$EUID" -ne 0 ]; then
  echo "[-] Please run as root (e.g., sudo ./scripts/build-iso.sh)"
  exit 1
fi

# Ensure archiso is installed
if ! command -v mkarchiso &> /dev/null; then
    echo "[*] mkarchiso not found. Installing archiso..."
    pacman -Syu --noconfirm archiso
fi

# Prepare directories
mkdir -p "$WORK_DIR"
mkdir -p "$OUT_DIR"

# Stage user configurations into airootfs (/etc/skel/ for default new users)
echo "[*] Staging AetherOS Glassmorphism dotfiles into Live OS..."
SKEL_DIR="$PROFILE_DIR/airootfs/etc/skel/.config"
mkdir -p "$SKEL_DIR"

cp -r "$PROJECT_ROOT/config/"* "$SKEL_DIR/"

# Auto-start Hyprland on live login
AUTOSTART_DIR="$PROFILE_DIR/airootfs/etc/skel"
cat << 'EOF' > "$AUTOSTART_DIR/.zprofile"
if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec Hyprland
fi
EOF

# Build ISO
echo "[*] Compiling ISO with mkarchiso (zstd high compression)..."
mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$PROFILE_DIR"

echo "======================================================"
echo " [✓] Build completed successfully!"
echo " ISO location: $OUT_DIR"
echo "======================================================"
