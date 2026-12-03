#!/usr/bin/env bash

set -euo pipefail

REPO="doubleddoge/dotfiles"

log()     { printf '==> %s\n' "$*"; }
install() { printf '==> Installing %s\n' "$1"; }

as_root() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    elif [ -n "${PRIV_CMD:-}" ]; then
        "$PRIV_CMD" "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    elif command -v doas >/dev/null 2>&1; then
        doas "$@"
    else
        echo "error: root required to install packages, but neither sudo nor doas was found" >&2
        return 1
    fi
}

if ! command -v git >/dev/null 2>&1; then
    install "git"
    if [ -f /etc/debian_version ]; then
        as_root apt update && as_root apt install -y git
    elif [ -f /etc/arch-release ]; then
        as_root pacman -Syu --noconfirm git
    elif [ -f /etc/fedora-release ]; then
        as_root dnf install -y git
    fi
fi

if ! command -v chezmoi >/dev/null 2>&1; then
    install "chezmoi"
    as_root sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$HOME/.local/bin"
    export PATH="$HOME/.local/bin:$PATH"
fi

log "Running chezmoi init --apply"
chezmoi init --apply "$REPO"

echo "=== Setup complete! Restart your shell to see changes. ==="
