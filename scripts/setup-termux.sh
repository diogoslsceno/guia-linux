#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Setup Automatizado para Termux no Android
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source-path=SCRIPTDIR
# shellcheck source=lib/common.sh
source "$SCRIPT_DIR/lib/common.sh"

echo "==> [Termux] Iniciando configuração de ambiente móvel..."

echo "==> Atualizando repositórios e limpando pacotes obsoletos..."
pkg update
pkg upgrade -y
apt autoremove -y
pkg clean

echo "==> Instalando dependências base..."
pkg install -y \
    curl wget git zsh ca-certificates gnupg \
    tar unzip zip jq build-essential clang make \
    tree fastfetch btop fzf htop tmux ncdu micro cmatrix termux-tools starship

install_oh_my_zsh
install_zinit
install_jetbrains_nerd_font termux
sync_dotfiles "$SCRIPT_DIR/../dotfiles" true

termux-reload-settings
set_default_zsh false

echo "==> [Termux] Configuração concluída! Execute 'exec zsh' ou abra uma nova sessão para aproveitar o novo terminal."
