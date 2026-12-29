<div align="center">

<img src="branding-kit/logos/png/xortex-emblem-gold-1024.png" width="180" alt="Xortex Logo"/>

# XORTEX

### A Debian-based Linux distribution engineered for speed, beauty, and power.

[![Base](https://img.shields.io/badge/base-Debian%20Trixie-A81D33?logo=debian&logoColor=white)](https://www.debian.org/)
[![Desktop](https://img.shields.io/badge/desktop-KDE%20Plasma%206-1D99F3?logo=kde&logoColor=white)](https://kde.org/plasma-desktop/)
[![Session](https://img.shields.io/badge/session-X11%20%2B%20KWin-F57C00)]()
[![Idle RAM](https://img.shields.io/badge/idle%20RAM-~911%20MB-brightgreen)]()
[![License](https://img.shields.io/badge/license-open%20source-blue)]()
[![Website](https://img.shields.io/badge/web-yadqasim.dev-gold)](https://yadqasim.dev)

**[Download](#download) · [Features](#-features) · [Screenshots](#-screenshots) · [Build It Yourself](#-build-it-yourself) · [Technical Details](#-technical-internals)**

</div>

---

## What is Xortex?

Xortex is a fully rebranded, performance-tuned Linux distribution built on **Debian Trixie (testing)** with the **KDE Plasma 6** desktop — surgically crafted boot-to-desktop with a custom solar identity, a Kali-style root-power security model, and an idle memory footprint under **1 GB** despite running a full modern Plasma desktop.

It is not a reskin. It is a re-engineering: every layer of the system — boot animation, kernel command line, memory management, window compositing, theming, shell experience, and first-run onboarding — has been deliberately designed, measured, and tuned.

> Built in public. Free and open source. Forever.
> Created by **Yad Qasim** — [yadqasim.dev](https://yadqasim.dev)

---

## Features

### Identity & Design
- **Solar boot animation** — custom Plymouth theme: an amber orbital Xortex emblem with a progress arc on midnight black, playing from the first seconds of boot
- **Full desktop rebrand** — no upstream branding anywhere: custom menu icon, avatar, wallpapers, color scheme, login screen, and lock screen
- **XortexSolar color scheme** — a dark amber/gold palette derived from the brand kit, applied across Qt and GTK applications
- **6 curated wallpapers** — 3 branded Solar designs with the Xortex emblem, 3 clean variants. Nothing else
- **Crisp typography** — system-wide font antialiasing, proper hinting, and tuned FreeType rendering
- **Branded terminal** — Konsole with a custom XortexSolar profile and a gold ANSI ASCII banner in zsh

### Power & Security
- **Kali-style root onboarding** — on first boot, Xortex asks you to create the root password. Root has full power over the system; use `su -` or `sudo`
- **Login required** — after setup, the system greets you with a proper login screen instead of auto-login
- **Working timezone & clock control** — change timezones from settings without errors (systemd sandbox issues identified and fixed at the distribution level)
- **Sane defaults** — no KDE Wallet nagging, no telemetry popups, no unnecessary daemons

### Performance
- **~911 MB idle RAM** with the full Plasma desktop running (baseline Debian KDE: ~1.1–1.3 GB)
- **zram compressed swap** — 2 GB compressed memory swap for responsiveness under pressure
- **X11 session by default** — lower latency and better compatibility in virtual machines and on real hardware
- **CPU 99.5% idle at rest** — background services audited and trimmed
- **Fast boot** — userspace boot time cut ~37% vs. baseline

### Curated Experience
- **Simplified System Settings** — only what matters to a user: display, network, users, power, appearance, sound, and about. No obscure KDE internals
- **About this system** — Xortex identity, project links, and credits built into Settings
- **Clean browser** — Chromium launches straight into a clean dark session: no first-run dialogs, no encryption prompts, no noise
- **Taskbar done right** — pinned exactly: Konsole, Dolphin, Chromium. Nothing else

---

## Screenshots

<div align="center">

| Solar Boot Animation | Branded Desktop |
|:---:|:---:|
| ![boot](docs/screenshots/boot-animation.png) | ![desktop](docs/screenshots/desktop.png) |

| System Settings (simplified) |
|:---:|
| ![settings](docs/screenshots/settings.png) |

</div>


---

## Download

ISO images are published on the **[Releases](../../releases)** page.

| Version | Size | SHA256 |
|---|---|---|
| xortex-1.3 | ~3.0 GB | see release notes |

Boot it in a VM (VirtualBox, VMware, QEMU) or write it to USB with `dd`, Rufus, Ventoy, or balenaEtcher. It runs as a live system with full persistence of the session.

> **Note:** GitHub release assets are limited to 2 GB per file. If the ISO is split into parts, download all parts and reassemble:
> ```bash
> cat xortex-1.3.iso.part-* > xortex-1.3.iso
> sha256sum xortex-1.3.iso   # verify against release notes
> ```

---

## Build It Yourself

Xortex is built by **ISO surgery**: start from a Debian live image, unpack the squashfs, mutate the root filesystem with the scripts in this repository, recompress, and reassemble the hybrid ISO.

```
.
├── auto/                  # live-build configuration entry points
├── config/
│   ├── hooks/live/        # chroot & binary hooks executed during image build
│   ├── includes.chroot/   # files overlaid into the live root filesystem
│   ├── includes.binary/   # files overlaid into the ISO image itself
│   ├── package-lists/     # apt package selections
│   └── preseed/           # debian-installer preseeding
├── branding-kit/          # the complete Xortex brand: logos, wallpapers, themes
├── runtime-overlay/       # runtime system: bootfix service, first-setup wizard, overrides
├── tools/                 # squashfs rebuild & ISO reassembly scripts
└── docs/                  # build reports, benchmarks, verification notes
```

Requirements: a Linux build machine (or VM) with `live-build`, `xorriso`, `squashfs-tools`, `isolinux`, and about 15 GB of scratch space.

```bash
# high level:
sudo lb config && sudo lb build          # or apply the surgery pipeline
bash tools/rebuild.sh                    # repack squashfs + xorriso reassembly
```

---

## Technical Internals

| Component | Choice | Why |
|---|---|---|
| Base | Debian Trixie (testing) | modern packages, stable core |
| Desktop | KDE Plasma 6, X11 | performance + VM compatibility |
| Window manager | KWin (X11) | proper compositing without Wayland-in-VM penalty |
| Memory | zram, 2 GB compressed swap | responsiveness at low RAM |
| Boot | Plymouth custom solar theme, isolinux+GRUB hybrid | brand from second zero, BIOS+UEFI boot |
| Init | systemd with tuned units | timedated sandbox fix, bootfix oneshot |
| Shell | zsh + custom banner + fastfetch | terminal experience is the distro's handshake |
| Theme | XortexSolar (Breeze Dark derivative) | consistent dark amber identity |

**Measured benchmark (VirtualBox, 4 vCPU, 4 GB):**

| Metric | Baseline | Xortex | Δ |
|---|---|---|---|
| Idle RAM | 1129 MB | **911 MB** | −19% |
| Userspace boot time | baseline | **−37%** | |
| CPU at idle | — | **99.5% idle** | |

---

## The Making

Xortex was designed and assembled end-to-end: brand kit generation, Plymouth animation engineering, squashfs surgery, polkit/systemd security policy tuning, KDE configuration architecture, performance profiling, and iterative boot-verification — every boot tested, every bug root-caused, every fix baked back into the image.

Full build reports and benchmark methodology are in [`docs/`](docs/).

---

## Author

**Yad Qasim** — [yadqasim.dev](https://yadqasim.dev)

If Xortex was useful or interesting to you, star the repository — it helps more than you think.

<div align="center">
<img src="branding-kit/logos/png/xortex-emblem-gold-1024.png" width="60" alt=""/>
<br/>
<sub>XORTEX — solar powered computing.</sub>
</div>
