# Xortex 1.3 — Final Status

## Where things stand RIGHT NOW
The final ISO (xortex-1.3) is compressing in the builder VM (~18 min step, started recently).
When done it auto-downloads to this PC, gets checksum-verified, swapped into the xorex-test VM
and boot-verified automatically. Nothing needed from you.

## What is fixed in 1.3 (all verified live in the running session first)
1. Timezone — root cause was systemd-timedated's own sandbox (ProtectSystem) blocking /etc
   writes on the live overlay, NOT polkit. Fixed via unit override. Baghdad default,
   changing timezone now actually applies.
2. Dark amber consistency — root cause of mixed light/dark apps: skel .profile exported
   QT_QPA_PLATFORMTHEME=qt5ct which bypasses Plasma color schemes. Removed. Settings,
   Dolphin, Konsole now all render XortexSolar dark amber.
3. Taskbar pins — exactly Konsole, Dolphin, Chromium. KDE junk pins gone. Correct config
   baked as the default template.
4. Terminal — gold XORTEX ASCII banner + fastfetch system info + branded dark XortexSolar
   konsole profile (default). A zsh syntax error that killed the banner is fixed.
5. Fonts — system-wide antialiasing/hinting (hintslight, lcd) + freetype interpreter v35.
6. Resolution — display auto-raises to 1920x1080 when a VM boots below it.
7. Screen lock — auto-lock disabled, no more lockouts.
8. Everything from 1.2 remains: kwin_x11 window manager, no KDE splash screen, KDE Wallet
   removed, Chromium gpg/encryption error fixed, Xortex logo menu icon, gold emblem avatar,
   Xortex user account, 6 brand wallpapers only, simplified settings, zram, X11 session,
   ~830-900MB idle RAM.

## Verified live evidence (screenshots in xorex/brandpass/)
- vd22: settings dark amber + simplified categories
- konsole: gold ascii banner confirmed printing cleanly
- taskbar: X logo menu, konsole/dolphin/chromium pins only
- clock: 6:48 PM Baghdad correct

## Known remaining nits (acceptable)
- Settings welcome text says "Plasma System Settings" (string compiled in the app binary,
  deep to patch — cosmetic only)
- About-this-system page lists KDE Plasma version numbers among system info
  (informative; full removal would require hiding the page entirely)

## Files
- ISO when done: Desktop\xorex\xortex-1.3.iso (+ x13.sha256)
- Builder holds the surgery tree for future incremental bakes
