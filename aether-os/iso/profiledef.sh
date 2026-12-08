#!/usr/bin/env bash
# ==============================================================================
# 🌌 AetherOS - Archiso Profile Definition
# ==============================================================================

iso_name="aether-os"
iso_label="AETHER_$(date +%Y%m)"
iso_publisher="AetherOS Community <https://github.com/aether-os>"
iso_application="AetherOS Live & Installation System"
iso_version="$(date +%Y.%m.%d)"
install_dir="arch"
buildmodes=('iso')
bootmodes=('bios.syslinux.mbr' 'bios.syslinux.eltorito'
           'uefi-ia32.grub.esp' 'uefi-x64.grub.esp'
           'uefi-ia32.grub.eltorito' 'uefi-x64.grub.eltorito')
arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '15')
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/etc/polkit-1/rules.d"]="0:0:750"
  ["/usr/local/bin/aether-welcome"]="0:0:755"
)
