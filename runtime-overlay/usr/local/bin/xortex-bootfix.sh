#!/bin/bash
chown root:root /etc 2>/dev/null
cp -f /usr/share/xortex/os-release /etc/os-release 2>/dev/null
cp -f /usr/share/xortex/os-release /usr/lib/os-release 2>/dev/null
chmod 644 /etc/os-release /usr/lib/os-release 2>/dev/null
# sudo power for live user
printf 'user ALL=(ALL) NOPASSWD: ALL\n' > /etc/sudoers.d/xortex-live
chmod 440 /etc/sudoers.d/xortex-live
# unlock root account so it can log in once password set
exit 0
