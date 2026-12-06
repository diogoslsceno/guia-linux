# ==============================================================================
# 🐚 .zshrc - Configuração Universal de Alta Performance & Segurança
# ==============================================================================

# Caminho da instalação do Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"

# Tema nativo desativado em favor do Starship Prompt
ZSH_THEME=""

# Configurações do Oh My Zsh
COMPLETION_WAITING_DOTS="true"
DISABLE_UNTRACKED_FILES_DIRTY="true"
ZSH_DISABLE_COMPFIX="true" # Previne bloqueios por permissões inseguras em multiusuários

# Plugins nativos leves do Oh My Zsh
plugins=(git sudo)

# Carrega Oh My Zsh se instalado
[[ -f "$ZSH/oh-my-zsh.sh" ]] && source "$ZSH/oh-my-zsh.sh"

# ------------------------------------------------------------------------------
# 📜 Histórico Seguro e Resiliente (anti-corrupção e deduplicação)
# ------------------------------------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_FCNTL_LOCK           # 🔒 Trava POSIX fcntl() contra corrupção em quedas/concorrência
setopt HIST_IGNORE_ALL_DUPS      # Remove duplicatas antigas
setopt HIST_FIND_NO_DUPS         # Não mostra itens repetidos na busca reversa
setopt HIST_IGNORE_SPACE         # 🔒 Comandos com espaço inicial não são gravados (ex: " export TOKEN=...")
setopt HIST_REDUCE_BLANKS        # Remove espaços em branco extras
setopt HIST_SAVE_NO_DUPS         # Não salva duplicatas no arquivo
setopt SHARE_HISTORY             # Compartilha e grava imediatamente entre sessões abertas

# ------------------------------------------------------------------------------
# 📦 Plugins via Zinit (Turbo Mode para abertura instantânea)
# ------------------------------------------------------------------------------
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [[ -f "${ZINIT_HOME}/zinit.zsh" ]]; then
    source "${ZINIT_HOME}/zinit.zsh"
    autoload -Uz _zinit
    (( ${+_comps} )) && _comps[zinit]=_zinit

    zinit wait lucid light-mode for \
        blockf atload"ZINIT[COMPINIT_OPTS]=-C; zicompinit; zicdreplay" \
            zsh-users/zsh-completions \
        if'(( $+commands[fzf] ))' \
            Aloxaf/fzf-tab \
            zdharma-continuum/fast-syntax-highlighting \
            zsh-users/zsh-history-substring-search \
            hlissner/zsh-autopair \
            agkozak/zsh-z \
        atload"!_zsh_autosuggest_start" \
            zsh-users/zsh-autosuggestions
fi

# ------------------------------------------------------------------------------
# 🚀 Starship Prompt
# ------------------------------------------------------------------------------
if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi

# ------------------------------------------------------------------------------
# 🌐 Variáveis de Ambiente & PATH Limpo (sem duplicatas)
# ------------------------------------------------------------------------------
export EDITOR="nano"
export NVM_DIR="$HOME/.nvm"

typeset -U path PATH # Garante que entradas duplicadas nunca se acumulem no PATH
() {
    local dir
    for dir in /usr/local/go/bin "$HOME/.cargo/bin" "$HOME/bin" "$HOME/.local/bin"; do
        [[ -d "$dir" ]] && path=("$dir" $path)
    done
    # Expõe Node padrão do NVM instantaneamente sem executar nvm.sh no boot
    if [[ -d "$NVM_DIR/versions/node" ]]; then
        local -a nvm_bins
        nvm_bins=("$NVM_DIR"/versions/node/*/bin(Nn))
        (( ${#nvm_bins} )) && path=("${nvm_bins[-1]}" $path)
    fi
}

if [[ -n "$PREFIX" && -d "$PREFIX/bin" ]]; then
    path=("$PREFIX/bin" $path)
fi
export PATH

# ------------------------------------------------------------------------------
# ⚡ Lazy-Loading (NVM, Conda, SDKMAN) — reduz boot de ~1.6s para <0.1s
# ------------------------------------------------------------------------------
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
    nvm() {
        unset -f nvm
        source "$NVM_DIR/nvm.sh"
        [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
        nvm "$@"
    }
fi

for _conda_prefix in "$HOME/anaconda3" "$HOME/miniconda3" "$HOME/miniforge3"; do
    if [[ -x "$_conda_prefix/bin/conda" ]]; then
        export _CONDA_BIN="$_conda_prefix/bin/conda"
        export _CONDA_SH="$_conda_prefix/etc/profile.d/conda.sh"
        conda() {
            unset -f conda
            if [[ -n "${_CONDA_BIN:-}" ]]; then
                local __conda_setup
                __conda_setup="$("$_CONDA_BIN" 'shell.zsh' 'hook' 2>/dev/null)"
                if [[ $? -eq 0 ]]; then
                    eval "$__conda_setup"
                elif [[ -f "${_CONDA_SH:-}" ]]; then
                    source "$_CONDA_SH"
                fi
            fi
            conda "$@"
        }
        break
    fi
done
unset _conda_prefix

export SDKMAN_DIR="$HOME/.sdkman"
if [[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]]; then
    sdk() {
        unset -f sdk
        source "$SDKMAN_DIR/bin/sdkman-init.sh"
        sdk "$@"
    }
fi

# ------------------------------------------------------------------------------
# ⚡ Aliases Úteis & Proteções contra Acidentes
# ------------------------------------------------------------------------------
alias cp="cp -i"                 # Pede confirmação antes de sobrescrever arquivos
alias mv="mv -i"                 # Pede confirmação antes de mover sobre arquivo existente
alias rm="rm -I"                 # Pede confirmação ao remover mais de 3 arquivos ou recursivo

alias l="ls -la"
alias ll="ls -lh"
alias la="ls -A"
alias ..="cd .."
alias ...="cd ../.."
alias c="clear"
alias zshconfig="$EDITOR ~/.zshrc"
alias reload="source ~/.zshrc"
