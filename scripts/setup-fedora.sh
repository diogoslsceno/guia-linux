#!/usr/bin/env bash
# ==============================================================================
# Setup Automatizado para Fedora Linux e Derivados RPM
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source-path=SCRIPTDIR
# shellcheck source=lib/common.sh
source "$SCRIPT_DIR/lib/common.sh"

guard_no_sudo

echo "==> [Fedora] Iniciando configuração de ambiente..."

echo "==> Atualizando sistema e limpando pacotes obsoletos..."
sudo dnf upgrade --refresh -y
sudo dnf autoremove -y
sudo dnf clean all

echo "==> Instalando dependências base..."
sudo dnf install -y \
    curl wget git zsh ca-certificates gnupg2 tar unzip \
    tree fastfetch btop fzf htop gparted gcc gcc-c++ make python3 \
    util-linux-user

install_oh_my_zsh
install_zinit
install_starship_script
install_jetbrains_nerd_font desktop
sync_dotfiles "$SCRIPT_DIR/../dotfiles" false
set_default_zsh true

echo "==> [Fedora] Instalação concluída com sucesso! Execute 'exec zsh' ou reinicie a sessão para aplicar todas as mudanças."
