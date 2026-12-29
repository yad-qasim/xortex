# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/README.Debian for examples

# the files are located in the bash package
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

# set default locale
if [ -z "$LANG" ]; then
    LANG="en_US.UTF-8"
fi

# Xortex environment
export XDG_CURRENT_DESKTOP=labwc
export QT_QPA_PLATFORMTHEME=qt5ct
export QT_AUTO_SCREEN_SCALE_FACTOR=1
export GDK_BACKEND=wayland,x11
export MOZ_ENABLE_WAYLAND=1
export EDITOR=mousepad

# if running bash, source ~/.bashrc
if [ -n "$BASH_VERSION" ]; then
    if [ -f "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc"
    fi
fi

# set the console keyboard layout
if [ "$XDG_SESSION_TYPE" = tty ] && [ -r /etc/default/console-setup ]; then
    . /etc/default/console-setup
    setupcon --save-only --force
fi
