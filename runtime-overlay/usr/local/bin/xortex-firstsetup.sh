#!/bin/bash
[ -e /tmp/.xortex-setup-done ] && exit 0
touch /tmp/.xortex-setup-done
export DISPLAY=:0
sleep 8
command -v kdialog >/dev/null || exit 0

kdialog --title "Welcome to Xortex" --msgbox "Welcome to Xortex 1.3 Solar!

Xortex is a free, open-source, public project.
Like Kali Linux, Xortex gives you a root account
with full power over the system.

You will now create the root password.

Project: github.com/yad-qasim/xortex
Author:  yadqasim.dev" 2>/dev/null

while true; do
  P1=$(kdialog --title "Xortex Setup" --password "Create the root password:" 2>/dev/null)
  if [ -z "$P1" ]; then
    kdialog --title "Xortex Setup" --error "A root password is required." 2>/dev/null
    continue
  fi
  P2=$(kdialog --title "Xortex Setup" --password "Confirm the root password:" 2>/dev/null)
  [ "$P1" = "$P2" ] && break
  kdialog --title "Xortex Setup" --error "Passwords do not match. Try again." 2>/dev/null
done

echo "root:$P1" | sudo chpasswd 2>/dev/null
sudo passwd -S root 2>/dev/null | grep -q " P " && OK=yes || OK=no

if [ "$OK" = yes ]; then
  kdialog --title "Xortex Setup" --msgbox "Root account created successfully!

From now on, log in as root for full system power,
or use 'sudo' / 'su -' from your user session.

Enjoy Xortex!" 2>/dev/null
else
  kdialog --title "Xortex Setup" --error "Could not set the root password.
You can retry manually with: sudo passwd root" 2>/dev/null
fi

# require login at next boot (no autologin)
sudo mkdir -p /etc/sddm.conf.d 2>/dev/null
printf '[Autologin]\nUser=\nSession=\n' | sudo tee /etc/sddm.conf.d/zz-noautologin.conf >/dev/null 2>&1
exit 0
