#!/bin/sh

# ========================================
# SHARED ENVIRONMENT
# ========================================

DOTFILES_EDITOR_BIN="$(command -v micro || echo nano)"
export EDITOR="$DOTFILES_EDITOR_BIN"
export VISUAL="$EDITOR"

if command -v gpg >/dev/null 2>&1; then
    DOTFILES_GPG_TTY="$(tty)"
    export GPG_TTY="$DOTFILES_GPG_TTY"
fi

export COLORTERM=truecolor
export TERM=xterm-256color

# ========================================
# PATH
# ========================================

add_to_path() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) export PATH="$1:$PATH" ;;
    esac
}

add_to_path "$HOME/.local/bin"
add_to_path "$HOME/.dotnet/tools"
add_to_path "$HOME/.dotnet/bin"
add_to_path "$HOME/go/bin"
add_to_path "$HOME/.spicetify"
add_to_path "$HOME/.cargo/bin"
add_to_path "$HOME/.local/share/JetBrains/Toolbox/scripts

if [ -f "$HOME/.cargo/env" ]; then
    . "$HOME/.cargo/env"
fi

if [ -n "${BASH_VERSION-}" ]; then
    case $- in
        *i*)
            BASHRC_PATH="$HOME/.config/bash/bashrc"
            [ -r "$BASHRC_PATH" ] && . "$BASHRC_PATH"
            ;;
    esac
fi

# ========================================
# FZF
# ========================================

export FZF_DEFAULT_COMMAND="fd --type f --hidden --follow --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --hidden --follow --exclude .git"

show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always --level=2 {} | head -200; else bat -n --color=always --line-range :500 {}; fi"
export FZF_CTRL_T_OPTS="--preview '$show_file_or_dir_preview' --height 60% --border --layout=reverse"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always --level=2 {} | head -200' --height 60% --border --layout=reverse"
export FZF_DEFAULT_OPTS="--height 60% --layout=reverse --border --inline-info --color=fg:#908caa,bg:#191724,hl:#ebbcba --color=fg+:#e0def4,bg+:#26233a,hl+:#ebbcba --color=border:#403d52,header:#31748f,gutter:#191724 --color=spinner:#f6c177,info:#9ccfd8,separator:#403d52"

# ========================================
# XDG BASE DIRECTORY SPECIFICATION
# ========================================

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_DIRS="/usr/local/share:/usr/share:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share"

mkdir -p "$XDG_CONFIG_HOME" "$XDG_DATA_HOME" "$XDG_STATE_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_DIRS"

# ========================================
# APPLICATION-SPECIFIC CONFIGURATION
# ========================================

export DOTNET_CLI_TELEMETRY_OPTOUT=1
export PATH="$PATH:$HOME/.dotnet/tools"

export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"

export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export NODE_REPL_HISTORY="$XDG_DATA_HOME/node_repl_history"

export PYTHONSTARTUP="$XDG_CONFIG_HOME/python/pythonrc.py"
export PYTHONHISTFILE="$XDG_STATE_HOME/python/history"
export PYTHON_HISTORY=/dev/null 

export LESSHISTFILE="$XDG_STATE_HOME/less/history"

export WGETRC="$XDG_CONFIG_HOME/wget/wgetrc"

# ========================================
# DISPLAY & LOCALE
# ========================================

if [ -z "$LANG" ]; then
    export LANG="en_US.UTF-8"
    export LC_ALL="en_US.UTF-8"
fi

if [ -n "$DISPLAY" ] || [ -n "$WAYLAND_DISPLAY" ]; then
    export QT_QPA_PLATFORMTHEME="qt5ct"
    export QT_AUTO_SCREEN_SCALE_FACTOR=0
fi

# ========================================
# PERFORMANCE / BEHAVIOR
# ========================================

export SYSTEMD_PAGER=""

# ========================================
# GPG
# ========================================

if command -v gpg >/dev/null 2>&1; then
    GPG_TTY="$(tty)"
    export GPG_TTY
fi

# ========================================
# SSH AGENT
# ========================================

if command -v ssh-agent >/dev/null 2>&1; then
    if [ ! -S "$SSH_AUTH_SOCK" ] 2>/dev/null; then
        SSH_ENV="$XDG_STATE_HOME/ssh/agent-environment"
        mkdir -p "$(dirname "$SSH_ENV")"

        if [ -f "$SSH_ENV" ]; then
            . "$SSH_ENV" >/dev/null
        fi

        if ! kill -0 "$SSH_AGENT_PID" 2>/dev/null; then
            (umask 077; ssh-agent -s > "$SSH_ENV")
            . "$SSH_ENV" >/dev/null
        fi
    fi
fi


