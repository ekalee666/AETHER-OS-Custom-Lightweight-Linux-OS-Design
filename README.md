## 🌌 AetherOS

> **"Ethereal Aesthetics, Featherweight Performance"**  
> An ultra-modern, open-source Linux Operating System distribution focused on cutting-edge **Glassmorphism 2.0 aesthetics** while maintaining a strict **idle RAM footprint below 250 MB**.

---

## ✨ Features

- **💎 Glassmorphism 2.0 UI**: Hardware-accelerated dual-kawase blur, subtle gradient borders, and smooth shadows powered by modern Wayland shaders.
- **⚡ Ultra-low RAM Footprint**: Idle memory consumption of **~220 MB - 260 MB**, leaving virtually all your RAM available for heavy applications, creative software, or gaming.
- **🌊 Spring-Physics Animations**: Natural cubic-bezier motion curves (`cubic-bezier(0.16, 1, 0.3, 1)`) making window manipulation feel responsive, fluid, and alive.
- **🎛️ Integrated Control Center**: macOS/iOS-style Quick Settings panel (Wi-Fi, Bluetooth, Night Light, Volume, Media Player, Do-Not-Disturb) integrated into the notification center.
- **🔍 Spotlight-Style Universal Launcher**: Centered fuzzy-search application launcher with instant indexing and frosted-glass visuals.
- **📦 Clean Package Base**: Built upon a stripped-down, rolling-release Arch Linux base with PipeWire modern audio stack and Wayland display server.

---

## 📊 Memory Allocation (Idle)

```
[ Kernel + Core OS: ~85MB ]  ─┐
[ Hyprland GPU WM : ~75MB ]  ─┼─> Total: ~225 MB Idle RAM!
[ Waybar Glass    : ~25MB ]  ─┤   (Compare to Windows 11: ~3.5GB, macOS: ~2.5GB)
[ SwayNC Center   : ~22MB ]  ─┤
[ PipeWire Audio  : ~18MB ]  ─┘
```

---

## 📂 Directory Structure

```
aether-os/
├── config/
│   ├── hypr/
│   │   └── hyprland.conf        # Window manager, blur rules, animations, keybindings
│   ├── waybar/
│   │   ├── config.jsonc         # Top status bar layout & widgets
│   │   └── style.css            # Frosted glass styling for Waybar
│   ├── swaync/
│   │   ├── config.json          # Control center widgets & notification layout
│   │   └── style.css            # Acrylic widget card styling
│   ├── rofi/
│   │   └── config.rasi          # Spotlight application launcher theme
│   └── kitty/
│       └── kitty.conf           # Fast, GPU-rendered translucent terminal
├── iso/
│   ├── packages.x86_64          # Archiso package manifest
│   └── profiledef.sh            # Bootloader & filesystem configuration
└── scripts/
    ├── build-iso.sh             # Script to compile bootable .ISO image
    └── install-dots.sh          # Quick-test script to install configs on existing Linux
```

---

## 🚀 How to Build the Bootable ISO

To compile a bootable `.iso` file of AetherOS (which you can flash to a USB drive or boot in VirtualBox/QEMU):

### Prerequisites
An Arch Linux environment (Native, Virtual Machine, WSL2, or a Docker container with privileged access).

### Build Command:
```bash
# Clone the repository
git clone https://github.com/your-username/aether-os.git
cd aether-os

# Run the build script
chmod +x scripts/build-iso.sh
sudo ./scripts/build-iso.sh
```

The resulting `aether-os-<date>-x86_64.iso` will be generated in the `out/` directory.

---

## 🧪 Testing Desktop Configurations Immediately

If you already have a Linux machine (or a VM with Arch Linux installed):
```bash
chmod +x scripts/install-dots.sh
./scripts/install-dots.sh
```
This will automatically symlink or copy all AetherOS desktop configurations into `~/.config/`.

---

## 📜 License
Distributed under the **MIT License**. See `LICENSE` for more information.

