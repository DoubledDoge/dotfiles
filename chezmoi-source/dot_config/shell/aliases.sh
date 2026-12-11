#!/bin/sh

# ========================================
# SHARED ALIASES
# ========================================

if command -v doas >/dev/null 2>&1; then
    alias sudo='doas '
    alias su='doas -s'
    alias sudoedit='doas micro'
else
    alias sudo='sudo '
fi

alias ls='eza --color=always --git --icons=always --group-directories-first'
alias ll='eza -l --color=always --git --icons=always --group-directories-first'
alias la='eza -la --color=always --git --icons=always --group-directories-first'
alias lsd='eza -d --color=always --git --icons=always --group-directories-first'
alias grep='batgrep'
alias find='fd'
alias cat='bat --paging=never'
alias less='bat'
alias rm='rip'
alias del='rip'
alias cp='fcp'
alias mv='mv -i'
alias tree='tre'
alias man='batman'
alias top='btop'
alias df='duf'
alias du='dust'
alias nano='micro'
alias zshrc='${=EDITOR} ~/.zshrc'
alias h='history'
alias p='ps -f'

alias c='clear'
alias update='topgrade --disable self_update'
alias ofetch='onefetch'
alias lzg='lazygit'
alias zj='zellij'
alias bench='hyperfine'
alias sr='sd'
alias denv='direnv edit .'
alias fzf='fzf --preview="bat --color=always --style=numbers --line-range=:500 {}" --height 60% --border --layout=reverse'

alias gs='git status'
alias gl='git lg'
alias gd='git diff'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gu='git pull'
alias gb='git branch'
alias gi='git init'
alias gcl='git clone'
alias gap='git ap'
alias gds='git ds'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'

alias h='history'
alias j='jobs -l'
alias ports='netstat -tulanp'
alias mv='mv -i'
alias help='help 2>&1 | bat --language=help --style=plain 2>/dev/null || help'

alias yta='yt-dlp --config-locations $XDG_CONFIG_HOME/yt-dlp/audio.conf'
alias ytv='yt-dlp --config-locations $XDG_CONFIG_HOME/yt-dlp/video.conf'
