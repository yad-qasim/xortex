# Xortex — Linux branding handoff
The entire package is intended for Devin and the developers integrating Xortex. The name references Kurdish **Xor**, meaning sun. The visual direction is graphite and solar amber.

## Start here
Read docs/Xortex-Devin-Implementation-Brief.md before modifying the operating-system repository.

## Contents
- wallpapers/branded/: Solar Core (default), First Light, Solar Flux — with logo.
- wallpapers/clean/: matching artwork without logo; use for lock screens, other aspect ratios and exact vector recomposition.
- logos/svg/: authoritative scalable logo, monochrome alternatives, outlined wordmark, lockups and app icon.
- logos/png/: original transparent masters and pixel-size variants for menus, installer and raster-only surfaces.
- boot/: 60 transparent animation frames, 3-second preview, static reference and portable generation source.
- theme/: machine-readable colors and UI tokens, CSS equivalents, terminal palette, ASCII logo.
- docs/: full branding and engineering handoff.
- SHA256SUMS: content integrity hashes, excluding itself.

All three final branded wallpapers are original rendered images, about 1672×941 pixels. They are not native 4K. Image-generated logos in the wallpaper previews are very close but not geometrically exact; the supplied SVG artwork is authoritative. Do not regenerate the logo when a precise vector can be used. Distro-specific themes, icon sets, installers, cursors and audio are implementation requirements, not assets claimed to be complete.
