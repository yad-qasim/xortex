# Xortex: hand off to zsh for interactive shells
if [ -t 1 ] && [ -x /bin/zsh ] && [ -z "$ZSH_VERSION" ] && [ -z "$XORTEX_NOZSH" ]; then
    exec zsh
fi
