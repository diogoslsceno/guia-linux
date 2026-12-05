#!/usr/bin/env bash
# ==============================================================================
# Setup Automatizado para Ubuntu / Debian e Derivados
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source-path=SCRIPTDIR
# shellcheck source=lib/common.sh
source "$SCRIPT_DIR/lib/common.sh"

guard_no_sudo

echo "==> [Debian/Ubuntu] Iniciando configuração de ambiente..."

echo "==> Atualizando sistema e limpando pacotes obsoletos..."
sudo apt update
sudo apt full-upgrade -y
sudo apt autoremove -y
sudo apt autoclean

echo "==> Instalando dependências base..."
BASE_PKGS=(curl wget git zsh ca-certificates gnupg tree htop gparted unzip build-essential)
for optional_pkg in fastfetch btop fzf software-properties-common; do
    if apt-cache show "$optional_pkg" >/dev/null 2>&1; then
        BASE_PKGS+=("$optional_pkg")
    fi
done
sudo apt install -y "${BASE_PKGS[@]}"

install_oh_my_zsh
install_zinit
install_starship_script
install_jetbrains_nerd_font desktop
sync_dotfiles "$SCRIPT_DIR/../dotfiles" false
set_default_zsh true

echo "==> [Debian/Ubuntu] Instalação concluída com sucesso! Execute 'exec zsh' ou reinicie a sessão para aplicar todas as mudanças."
