# Xortex OS — Implementation Documentation

## Architecture
- Base: Debian 13 (trixie) live system, built with live-build in a dedicated builder VM
- Desktop: KDE Plasma 6 (Wayland on hardware, X11 auto-selected in VMs)
- Display manager: SDDM, autologin for live session
- Build pipeline: host config → builder VM chroot → squashfs → hybrid ISO

## Brand implementation (from Xortex Complete Brand Kit)
| Surface | Implementation |
|---|---|
| Boot animation | Plymouth script theme `xortex-solar`: 60-frame orbital animation at ~25fps effective, static gold mark + revolving amber orbit, #090B0F background, wordmark beneath |
| Bootloader | GRUB/syslinux entries renamed "Xortex"/"Xortex (fail-safe mode)", Solar Core splash, hostname=xortex boot param |
| Wallpapers | 3 plasma wallpaper packages: XortexSolarCore (default), XortexFirstLight, XortexSolarFlux in /usr/share/wallpapers + /usr/share/backgrounds/xortex |
| Color scheme | XortexSolar.colors — full KDE color scheme from brand tokens (Midnight/Graphite/Solar Amber/Moonlight) |
| Global theme | org.xortex.desktop look-and-feel package, set as default |
| Login (SDDM) | WhiteSur theme with Solar Core background, amber accents |
| Lock screen | First Light wallpaper via kscreenlockerrc default |
| Terminal | Konsole XortexSolar colorscheme converted from xortex-terminal.json (16 ANSI colors), Xortex profile default |
| CLI identity | fastfetch with official XORTEX ascii art (interactive shells only), os-release NAME=Xortex LOGO=xortex ANSI_COLOR amber |
| Icons | xortex app icon family installed into hicolor 16-1024px, pixmaps fallback |
| Performance profiles | xortex-profile performance/balanced/visual + menu entries |

## Performance implementation
1. ldconfig cache pre-built in image (was 17s of every boot)
2. Tor installed but not autostarted (was 5.5s + RAM)
3. Baloo indexing disabled by default
4. zram compressed swap via xortex-zram.service (zstd, 2GB, priority 100)
5. KWin: blur/contrast off in Balanced default, fast animation speed, electric edges off
6. xortex-virt-session.service: detects virtualization, selects plasmax11 for VMs (broken vmwgfx workaround), plasma/wayland on hardware
7. fontconfig caches pre-built

## Reproducibility
- config/package-lists/plasma.list.chroot — plasma stack in build config
- hooks in config/hooks: boot branding (binary), locales, branding (chroot)
- brandpass/ — all brand assets + apply-brand8.sh mutation script

## Known limitations
- Plymouth password prompt is minimal (live boot has no LUKS); needs full prompt art for encrypted installs
- No installer — live ISO only at this stage
- VirtualBox 3D channel broken upstream for Plasma 6 Wayland; X11 session is the documented workaround and is auto-selected
- Wallpapers are 1672x941 source art (not native 4K) — per brand kit reality
