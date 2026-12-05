#!/usr/bin/env bash
# ==============================================================================
# Setup Automatizado para Arch Linux e Derivados
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source-path=SCRIPTDIR
# shellcheck source=lib/common.sh
source "$SCRIPT_DIR/lib/common.sh"

guard_no_sudo

echo "==> [Arch Linux] Iniciando configuração de ambiente..."

echo "==> Atualizando sistema e limpando pacotes órfãos/cache..."
sudo pacman -Syu --noconfirm
mapfile -t ORPHANS < <(pacman -Qtdq || true)
if [ "${#ORPHANS[@]}" -gt 0 ]; then
    sudo pacman -Rns --noconfirm "${ORPHANS[@]}"
fi
sudo pacman -Sc --noconfirm

echo "==> Instalando dependências base, Starship e Fonte..."
sudo pacman -S --needed --noconfirm \
    curl wget git zsh base-devel ca-certificates gnupg \
    tar unzip python tree fastfetch btop fzf htop gparted \
    starship ttf-jetbrains-mono-nerd

install_oh_my_zsh
install_zinit
sync_dotfiles "$SCRIPT_DIR/../dotfiles" false
set_default_zsh false

echo "==> [Arch Linux] Instalação concluída com sucesso! Execute 'exec zsh' ou reinicie a sessão para aplicar todas as mudanças."
