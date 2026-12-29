# XORTEX
## Brand system & Linux integration brief for Devin
**Handoff v1.0 — proposed visual identity, implementation contract and QA plan**

### 1. Mission
Brand the existing Xortex Linux operating system end to end, from first boot to shutdown, so that every surface feels like one intentional product rather than a stock distribution with a replacement wallpaper. Deliver functional platform-native themes, not screenshots of an interface. Use the provided assets; do not invent a different mark or change the brand palette casually.

The product name is **Xortex**; the display wordmark is **XORTEX**. The name references **Xor**, the Kurdish word for sun. The concept is a solar core and four diagonal rays forming an X. The identity should be modern, confident, technical, minimal and warm. It must not mimic the logo, UI or trade dress of another distribution. Preserve appropriate upstream notices, licensing and distribution ancestry wherever required.

Proposed tagline: **A new dawn for Linux.** Use it on the installer welcome screen, website or release material where meaningful. Do not add it to every screen. The product's actual capabilities, target audience, edition names, package URLs, support links and version numbers must come from the repository or owner, not assumptions.

### 2. First investigate the existing system
Before changing anything, inspect the Git repository, build scripts, current OS images and configuration. Identify:
- Base distribution, package manager, update mechanism, supported releases/architectures, initramfs builder and boot method (GRUB, systemd-boot or other).
- Whether Plymouth is installed, configured and supported; existing theme selection and initramfs integration.
- Desktop environment and session (GNOME, KDE Plasma, XFCE, custom), toolkit versions (GTK/Qt), compositor and display server.
- Display manager (GDM, SDDM, LightDM or other), lock screen, installer (Calamares, Anaconda, custom or other) and live ISO build system.
- Existing branding, custom packages, distro identity metadata, update/recovery screens, configuration propagation and test harness.
- User-controlled settings vs. system defaults, encryption, secure boot requirements, supported GPUs and fallback paths.

Document findings in a short repo-specific plan. Make incremental changes on a dedicated branch with small commits and retain a rollback path. Do not force a different desktop, change the base distro, replace the bootloader or install unnecessary services just to apply the brand. Use the current repository as the source of truth; where a component is absent, mark it N/A.

### 3. Logo and wordmark
**Authoritative assets:** logos/svg/xortex-emblem-gold.svg, xortex-emblem-white.svg, xortex-emblem-black.svg, xortex-wordmark-light.svg, xortex-wordmark-dark.svg and the horizontal/stacked lockups. SVGs use fixed outlines, not live font text for the wordmark. Source geometry is in logos/svg/generate-vector.py.

- Primary mark: four angular diagonal rays surrounding a small golden sun; overall X silhouette.
- Gold is primary on dark surfaces. Light monochrome or black monochrome when contrast requires it.
- Orbit circle is used only for boot animation; it is not permanently part of the logo.
- Leave clear space around the mark of at least one-quarter of the visible mark width. Keep the center dot and four ray gaps visible at small sizes.
- Do not stretch, rotate the stationary mark, add bevels/drop shadows to official logos, redraw rays, use unrelated suns or alter the wordmark tracking.
- Use the icon exports under logos/png for 16/24/32/48/64/96/128/192/256/512/1024 px. Use the app icon square backdrop when identity must stand alone in an app menu; use bare transparent emblem elsewhere.
- For very small icons inspect the raster and ensure the center and gaps remain recognizable. Create a dedicated optically simplified export only if necessary and document it.
- Logo files are proposed master artwork; conduct independent name/logo clearance if planning a public release. No trademark verification was performed.

### 4. Color system
Use theme/xortex-tokens.json as the cross-toolkit source. theme/xortex-tokens.css is reference data for web/custom shell styling, not a complete GTK or Qt theme.

| Role | Value | Use |
|---|---|---|
| Midnight | #090B0F | boot background, dark mode root |
| Graphite | #171B22 | navigation, panels, cards |
| Raised | #222831 | elevated windows, contextual surfaces |
| Border | #343D49 | subtle separation |
| Solar amber | #FFB547 | active focus, selected control, brand |
| Solar flare | #F77B31 | occasional secondary brand highlight, not every warning |
| Moonlight | #EAEDF0 | primary text on dark |
| Dust | #929AA5 | secondary text on dark |

Dark is the proposed flagship aesthetic, not a justification for forcing all user sessions to dark mode. Provide a light variant where supported using the tokens: warm white root #F7F5F1, white surfaces, dark #171B22 text and darker amber #925400 accent. Use dark text on bright amber; do not use light text on pale amber without contrast verification. Error/success/info have separate semantic colors. Never rely only on color for states.

Maintain at least 4.5:1 contrast for normal text and 3:1 for large text and essential non-text controls where applicable. Run contrast checks on actual composited states, including disabled, selected, focus and tooltip styling. Avoid making every control orange; reserve amber for selected, primary and focus states. Neutral dark surfaces dominate. No saturated orange full-screen UI, decorative neon grid or gratuitous gradients.

### 5. Typography, geometry and motion
- UI: Noto Sans or the platform's established accessible sans-serif; terminal: DejaVu Sans Mono or supported monospace. The actual wordmark is its vector, not a system label rendered with arbitrary tracking.
- Proposed base UI 14 px at logical scale (use toolkit-native units and accessibility scaling). Distinguish page titles, labels, body text and metadata by weight/size, not decorative uppercase.
- Ensure Kurdish localization, if introduced, has complete characters and shaping for the dialect(s) supported; Sorani in Arabic script requires RTL layout testing. Respect user locale, script and direction.
- Use a 4 px base spacing rhythm (4, 8, 12, 16, 24, 32). Subtle 6/10/14 px corner-radius tiers if consistent with the existing desktop. Do not replace native control behavior.
- Proposed normal animation 180 ms, quick feedback 120 ms, modal 220 ms. Smooth opacity/transforms only where native toolkit permits; avoid gratuitous animation on interactions. Respect reduced-motion settings; startup fallback can be static.
- Keyboard focus rings are visible and high contrast; preserve keyboard navigation, screen readers, scaling and accessibility settings.

### 6. Wallpapers
Install the three branded images under a project-controlled system wallpaper path, e.g. /usr/share/backgrounds/xortex/ if suitable for the distro.

| Name | File | Purpose |
|---|---|---|
| Solar Core | wallpapers/branded/xortex-solar-core.png | Proposed default; luminous solar X, dark graphite |
| First Light | wallpapers/branded/xortex-first-light.png | Kurdistan-inspired sunrise, warmer alternative |
| Solar Flux | wallpapers/branded/xortex-solar-flux.png | Dark eclipse and magnetic flares |

Use the clean versions as source artwork for lock screens or if adapting to a new display aspect ratio. These are generated originals at about 1672×941, not native 4K. Preserve original files. Image-generated brand lockups differ slightly in geometry; for release-quality precise identity, composite the authoritative SVG at the visual location of the supplied branded reference on the matching clean artwork using the repo's standard graphics pipeline. Maintain dark quiet areas for icons and desktop readability. Test 16:9, 16:10, 4:3, ultrawide, high-DPI and multi-monitor. Do not distort artwork to fill mismatched aspect ratios; use proportional crop or letterbox where appropriate. Generate native-resolution versions as needed rather than advertising upscaled pixels as native 4K.
Register wallpaper entries in the actual desktop environment. Set Solar Core as a default for new accounts/live sessions; preserve existing user wallpaper choices after upgrades. Include all variants in installed and live sessions.

### 7. End-to-end boot experience
Target sequence: firmware/bootloader → system splash → display manager or desktop → session transitions → shutdown/reboot.

**Bootloader:** skin the existing supported bootloader. If GRUB, use a low-contrast dark background, restrained gold active entry, light labels and a clean logo. Maintain readable boot options, rescue entries, timeout indication, keyboard access and a fallback. If another bootloader only supports text or simple theming, use supported capabilities. Do not hide recovery or diagnostic choices, change boot ordering, alter signing, or edit firmware.

**Boot splash:** implement the native Plymouth theme only if Xortex uses Plymouth, otherwise use the existing equivalent. Files boot/frames/frame-00.png to frame-59.png are transparent 320×320 sprites, arranged for a 60-frame seamless 3-second revolution at 20 fps. The gold mark remains static; an amber orbital segment travels around it. Use centered geometry, background #090B0F, the wordmark under the emblem and matching reference boot/boot-preview.png. Keep the animation proportional, crisp and calm. The orbit is indeterminate; never invent percentages. If displaying real progress, only use actual system progress and maintain a sensible fallback.
- Use the theme engine's supported image/sprite refresh APIs and preload/scale assets without expensive per-frame disk reads. Avoid unnecessary large full-screen frame textures.
- Preserve and integrate all native password and LUKS prompts, errors, recovery, disk checks, update progress and text console switching. Prompt UI must remain functional even during animation. No masking or intercepting disk encryption or login credentials.
- Use a static frame if graphics acceleration, scaling, reduced-motion or the render path cannot support animation. Never delay startup to complete an animation.
- Ensure theme detection, image paths and initramfs bundle regeneration use the actual distro's package lifecycle. Do not manually run blind bootloader/initramfs commands on production hardware. Test first with a disposable VM snapshot.
- Use the same identity for shutdown/reboot and allow native session shutdown state to remain visible.
- Plymouth script API reference: https://wiki.freedesktop.org/Software/Plymouth/Scripts/
- The supplied GIF is only a visual preview; a GIF is not the installed theme. The handoff intentionally does not include an untested distro-specific Plymouth package.

### 8. Login, lock and sessions
Apply branding to the installed display manager through its supported theme or configuration. Center or place the exact mark above the authentication area, use a clean Solar Core/First Light background with contrast treatment, keep username/password inputs readable and lightweight. Do not replace authentication or modify PAM for aesthetics. Preserve session chooser, accessibility menu, keyboard layout, password feedback, screen reader, virtual keyboard and shutdown/restart controls. Handle multiple monitors, portrait screens, scaling and idle locking. Avoid displaying plaintext sensitive info or inventing an account name. Ensure lock screen and greeter visually relate to the desktop but respect platform-specific restrictions.

### 9. Desktop shell, settings and toolkits
Customize the existing DE; do not fork an entire shell for a color change.
- Use matching shell theme, panel/taskbar and menus, notifications, quick settings, volume/network/battery, workspace switcher, launcher and system tray.
- Brand the start/app menu with the SVG app icon. Use native menu and search semantics. Keep focus/hover selected/disabled states legible.
- Dark panels, simple borders, sparse amber highlights, no unnecessarily translucent or glossy elements.
- Standardize titlebars, tabs, dialogs, file picker, list selection, checkboxes, buttons, toggles, input validation, sliders, scrollbars and close/minimize/maximize affordances.
- Apply GTK/Qt-native theming as supported, including relevant versions. Do not inject fragile selectors in third-party apps or override all app colors; ensure common system apps still have readable defaults.
- Settings/About: exact product name and emblem, current build version, distribution base and kernel where appropriate, architecture, license/support links sourced from repository. Avoid presenting Xortex as the Linux kernel or claiming capabilities unsupported by the build.
- Provide dark/light settings if supported. Respect system theme, existing users, high contrast, accent customization, fractional scale and reduced motion.

### 10. System icon and cursor design
Included: Xortex identity icon, not a full icon theme. Build a matching icon-theme layer on top of the existing compatible theme, with fallbacks for unimplemented icons. Use original or properly licensed icon geometry. Use clear, recognizable symbols for file manager, terminal, settings, package manager, system monitor, browser and standard folder/device/mime/status icons; do not force every app icon to gold. Use graphite, amber accents and medium stroke weights. Preserve semantic status colors and symbolic monochrome variants. Test distinct icons at 16/24/32 px and at high DPI. Follow platform lookup and inheritance conventions; ship source SVG and required PNG sizes, attribution and license records.

Cursor: use a compact sharp pointer, visible dark/light contrasting outline and subtle amber busy state, with platform-native hotspot metadata and sizes. Include normal, text, resize, link, move, forbidden, precision and busy states. Never prioritize decoration over usability. Test on bright and dark backgrounds. This is a requirement for implementation, not an included complete cursor theme.

### 11. Terminal and CLI personality
Use theme/xortex-terminal.json for dark foreground, background, selection, cursor and ANSI-16 palette. Convert to installed terminal-specific formats rather than treating JSON as universally supported. Preserve user overrides, terminal font, ANSI semantic legibility and shell behavior.
Use theme/xortex-ascii.txt optionally in a system information tool (e.g. fastfetch, if it is already installed or consciously added). Do not add unrequested extra output to .bashrc or programmatic/non-interactive shells. Use Xortex OS information only where accurate. Keep the login MOTD minimal and functional.

### 12. Installer, live system, release and recovery
Brand the current installation workflow, including live welcome, language selection, install/try options, progress and finished/reboot screens. Use existing accessible native widgets. Do not alter partitioning, encryption, consent, destructive-operation warnings, user setup or installation behavior for appearance. Do not obscure error details.
Use the solar landscape as the welcome/release visual; avoid excessive advertising. Installer logos should be exact vectors; use background artwork where text remains readable.
Add consistent identity to live ISO menu, ISO metadata, desktop shortcuts, rescue and updater interfaces. Keep diagnostics fully visible. Use actual release version/build information and verified download/checksum links. Use a coherent release-art template on the website, ISO download pages, help and docs. Use the actual existing branding/license metadata and update only what the project is entitled to change.

### 13. Optional audio
If the product includes sound themes, create original short sounds rather than copying another OS. Keep startup/shutdown sound optional/off by default; subtle warm synth chime, roughly 1 second, no abrupt peaks. Notifications should be brief with distinct warning and success variants where the existing desktop supports them. Respect mute/do-not-disturb, accessibility and system volume. Package proper license information. No sound files are included in this handoff, and no music is required for boot.

### 14. Asset governance and repository layout
Treat this archive as immutable input, and import copies into a dedicated versioned branding source directory appropriate for the project. Suggested components:
- brand/source/{logos,wallpapers,boot}
- brand/themes/{desktop,gtk,qt,greeter,bootloader,plymouth,installer}
- brand/icons, brand/cursors, brand/tokens
- packaging/ (existing distro packaging/build system)
- docs/branding, qa/visual-regression (adapt to current conventions)

Use package-owned system files and deterministic build steps. Use project identifiers/names that are unique and compatible with existing package naming. Avoid modifying upstream packages' files outside the packaging mechanism. Do not break upgrades, downloads, signing, checksums or reproducibility. Record any additional asset origins, dependencies and licenses. Preserve original supplied artwork; publish updated variants in separate paths with clear provenance. Use SHA256SUMS to verify handoff files.

### 15. Delivery phases and acceptance criteria
**Phase 1 — Audit + token/assets import**
- Document actual base/DE/DM/boot/integration choices and package layout.
- Import exact master logo, SVG/PNG family, wallpapers, boot sprites and token files.
- Record asset sources and resolutions. No unresolved service/runtime secrets in repo.

**Phase 2 — Desktop brand**
- Install default and alternative wallpapers; implement shell/menu/settings/terminal theme on existing stack.
- Verify actual installed session and live session; preserve user overrides.
- Produce dark/light screenshots of desktop, settings, launcher, terminal, dialogs and notifications.

**Phase 3 — Boot + authentication**
- Implement bootloader appearance only where supported, Plymouth or current splash, login, lock and shutdown treatment.
- Demonstrate full VM boot animation and login without stalling startup.
- Test display at common resolutions, encrypted and unencrypted boot if supported, text fallback, recovery entry, shutdown and reboot. No password prompt regressions.

**Phase 4 — Installer + distribution**
- Brand installer, live startup, updater, About and release/ISO assets; improve icon and cursor theme where supported.
- Build bootable ISO through the normal project pipeline; no placeholder product information or upstream licensing removals.
- Install in VM, reboot, update, snapshot rollback. Check packaging, source and license records.

**Phase 5 — QA and evidence**
- Test standard/default and alternate wallpapers, dark/light, reduced motion, 100/125/150/200% scaling when applicable, multi-monitor, keyboard navigation, focus and contrast. Test common system apps and toolkit versions.
- Check boot with recovery/diagnostics and disk encryption; preserve display-manager authentication and logout behavior.
- Ensure no extra services, artificial boot delays or crashes. Record startup time with/without changes if measurable, asset footprint and any known GPU fallback.
- Validate actual bootable ISO, installation/reboot/update/recovery in VM before proposing release. Do not claim hardware tests you did not perform.
- Deliver changed-files list, commits, integration instructions, before/after screenshots and video of boot/login/shutdown, verified test results, package and ISO path, checksum and remaining limitations.

### 16. Instruction to Devin
Implement this as a production-quality, cohesive branding milestone in the existing repository. Start with the audit, preserve functionality and existing architecture, reuse supplied artwork, and work through the acceptance criteria. Any proposed deviation from the master emblem or core colors needs a reason and owner approval. If a component is incompatible with the actual OS, document why and use the supported equivalent rather than faking integration. Do not commit generated secrets or silently change OS policy/security. Supply evidence of every completed surface and identify what remains unimplemented.

**Handoff status:** visual concept, three branded and three clean wallpapers, raster and vector logo family, boot loop and frames, reference theme tokens and terminal palette are provided. Full DE/GTK/Qt theme packages, Plymouth integration, installer skins, production icon/cursor/audio sets, 4K native wallpaper and actual OS installation/testing remain for implementation.
