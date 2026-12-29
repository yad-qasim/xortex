# Xortex 1.3 Solar — Release Notes

## Installation / Download

The ISO is ~3.0 GB. If split into parts (GitHub 2 GB asset limit):

```bash
cat xortex-1.3.iso.part-aa xortex-1.3.iso.part-ab > xortex-1.3.iso
sha256sum xortex-1.3.iso   # compare with SHA256SUMS
```

Write to USB: `dd`, Rufus, Ventoy, or balenaEtcher. Or attach directly in VirtualBox/VMware/QEMU.

## First boot

1. Solar boot animation plays
2. The desktop loads with the Xortex dark amber theme
3. **The Xortex First Setup wizard launches** — create your root password (Kali-style)
4. After setup, root has full power: `su -` or `sudo`

## Verified in this build

- Timezone changes apply without errors (Iraq time default: Asia/Baghdad)
- Window manager, title bars, taskbar pins (Konsole, Dolphin, Chromium)
- KDE Wallet removed — no encryption/password popups
- Chromium clean first-run
- ~911 MB idle RAM, zram active, X11 session
- Settings simplified; About shows Xortex + project links
