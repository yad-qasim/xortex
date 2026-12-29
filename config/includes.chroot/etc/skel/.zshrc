# Xortex zsh — Kali-style colorful interactive shell
autoload -U colors && colors

# colorful two-part prompt: user@host in gold, path in blue, red on error
PROMPT='%F{214}┌──(%n@%m%F{214})-[%F{33}%~%F{214}]
%F{214}└─%f%F{202}>%f '

# history
HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_DUPS SHARE_HISTORY

# completion with colors
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# colored command output
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ip='ip --color=auto'
alias diff='diff --color=auto'
alias ll='ls -alF --color=auto'
alias la='ls -A --color=auto'

# LS colors: dirs blue, execs green, archives red, images magenta
export LS_COLORS='di=1;34:ln=1;36:ex=1;32:*.zip=1;31:*.tar=1;31:*.gz=1;31:*.jpg=1;35:*.png=1;35:*.mp4=1;35:*.ttf=0;33'

# syntax highlighting + autosuggestions (Kali style)
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh 2>/dev/null
ZSH_HIGHLIGHT_STYLES[command]='fg=green'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red'
ZSH_HIGHLIGHT_STYLES[path]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[alias]='fg=green,bold'
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# xortex info on new shell
fastfetch 2>/dev/null
