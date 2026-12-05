#!/usr/bin/env bash
# ==============================================================================
# Biblioteca Compartilhada para Scripts de Provisionamento (guia-linux)
# ==============================================================================

_COMMON_TMP_DIRS=()

_cleanup_tmp_dirs() {
    local d
    if [ "${#_COMMON_TMP_DIRS[@]}" -eq 0 ]; then
        return 0
    fi
    for d in "${_COMMON_TMP_DIRS[@]}"; do
        [ -n "$d" ] && rm -rf -- "$d"
    done
}

trap _cleanup_tmp_dirs EXIT

guard_no_sudo() {
    if [ "$(id -u)" -eq 0 ] && [ -n "${SUDO_USER:-}" ]; then
        echo "Erro de segurança: não execute este script com 'sudo'." >&2
        echo "Execute como seu usuário regular; privilégios serão solicitados quando necessário." >&2
        exit 1
    fi
}

_download_and_run_sh() {
    local url="$1"
    shift
    local tmp_dir
    tmp_dir="$(mktemp -d)"
    _COMMON_TMP_DIRS+=("$tmp_dir")
    local script_path="$tmp_dir/installer.sh"
    curl --proto '=https' --tlsv1.2 -fsSL "$url" -o "$script_path"
    sh "$script_path" "$@"
    rm -rf -- "$tmp_dir"
}

install_oh_my_zsh() {
    echo "==> Configurando Oh My Zsh..."
    if [ ! -d "$HOME/.oh-my-zsh" ]; then
        _download_and_run_sh \
            "https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh" \
            "" --unattended
    fi
}

install_zinit() {
    echo "==> Instalando Zinit..."
    local zinit_home="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
    if [ ! -d "$zinit_home" ]; then
        mkdir -p "$(dirname "$zinit_home")"
        git clone --depth=1 https://github.com/zdharma-continuum/zinit.git "$zinit_home"
    fi
}

install_starship_script() {
    echo "==> Instalando Starship Prompt..."
    if ! command -v starship >/dev/null 2>&1; then
        _download_and_run_sh "https://starship.rs/install.sh" -s -- -y
    fi
}

install_jetbrains_nerd_font() {
    local mode="${1:-desktop}"
    local tmp_dir
    tmp_dir="$(mktemp -d)"
    _COMMON_TMP_DIRS+=("$tmp_dir")
    local zip_path="$tmp_dir/JetBrainsMono.zip"
    local url="https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip"

    if [ "$mode" = "termux" ]; then
        echo "==> Baixando e aplicando JetBrains Mono Nerd Font (Termux)..."
        mkdir -p "$HOME/.termux"
        curl --proto '=https' --tlsv1.2 -fsSL "$url" -o "$zip_path"
        unzip -oq "$zip_path" "JetBrainsMonoNerdFont-Regular.ttf" -d "$tmp_dir"
        mv -f "$tmp_dir/JetBrainsMonoNerdFont-Regular.ttf" "$HOME/.termux/font.ttf"
        rm -rf -- "$tmp_dir"
        return 0
    fi

    echo "==> Instalando JetBrains Mono Nerd Font..."
    local font_dir="$HOME/.local/share/fonts"
    mkdir -p "$font_dir"
    if [ ! -f "$font_dir/JetBrainsMonoNerdFont-Regular.ttf" ]; then
        curl --proto '=https' --tlsv1.2 -fsSL "$url" -o "$zip_path"
        unzip -oq "$zip_path" -d "$font_dir"
        fc-cache -f "$font_dir"
    fi
    rm -rf -- "$tmp_dir"
}

sync_dotfiles() {
    local dotfiles_dir="$1"
    local with_termux="${2:-false}"

    if [ ! -d "$dotfiles_dir" ]; then
        return 0
    fi

    echo "==> Sincronizando dotfiles..."
    mkdir -p "$HOME/.config"
    [ -f "$HOME/.zshrc" ] && cp "$HOME/.zshrc" "$HOME/.zshrc.bak"
    [ -f "$HOME/.config/starship.toml" ] && cp "$HOME/.config/starship.toml" "$HOME/.config/starship.toml.bak"
    cp "$dotfiles_dir/.zshrc" "$HOME/.zshrc"
    cp "$dotfiles_dir/starship.toml" "$HOME/.config/starship.toml"
    chmod 600 "$HOME/.zshrc"
    chmod 644 "$HOME/.config/starship.toml"

    if [ "$with_termux" = "true" ] && [ -f "$dotfiles_dir/termux.properties" ]; then
        mkdir -p "$HOME/.termux"
        [ -f "$HOME/.termux/termux.properties" ] && cp "$HOME/.termux/termux.properties" "$HOME/.termux/termux.properties.bak"
        cp "$dotfiles_dir/termux.properties" "$HOME/.termux/termux.properties"
        chmod 644 "$HOME/.termux/termux.properties"
    fi
}

set_default_zsh() {
    local use_sudo="${1:-true}"
    local zsh_bin
    zsh_bin="$(command -v zsh || true)"
    if [ -n "$zsh_bin" ] && [ "${SHELL:-}" != "$zsh_bin" ]; then
        echo "==> Definindo ZSH como shell padrão..."
        if [ "$use_sudo" = "true" ] && command -v sudo >/dev/null 2>&1; then
            sudo chsh -s "$zsh_bin" "${USER:-$(id -un)}" || true
        else
            chsh -s "$zsh_bin" "${USER:-$(id -un)}" || true
        fi
    fi
}
