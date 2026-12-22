# 🎩 GuiaLinuxFedora

> Guia pessoal de comandos e configurações para **Fedora Linux**, distribuição mantida pelo projeto Fedora e patrocinada pela Red Hat.
>
> ⚠️ **Atenção:** este guia foi adaptado para o ecossistema Fedora/RPM (`dnf`). Leia cada seção antes de executar comandos com `sudo`, remoção de pacotes ou alteração de configurações.

---

# 1. 💻 Comandos úteis do terminal

## 1.1 📍 Navegação e diretórios

| Comando | Função |
|---|---|
| `pwd` | Mostra o caminho completo do diretório atual. |
| `ls` | Lista arquivos e pastas do diretório atual. |
| `cd nome-da-pasta` | Entra em uma pasta específica. |
| `cd ..` | Volta para o diretório anterior. |
| `cd ~` | Vai para o diretório home do usuário. |
| `mkdir nome-da-pasta` | Cria uma nova pasta. |
| `mkdir -p caminho/completo` | Cria múltiplas pastas caso não existam. |
| `touch arquivo.txt` | Cria um arquivo vazio. |
| `tree` | Mostra a estrutura de diretórios em formato de árvore. Requer instalação. |

## 1.2 📁 Copiar, mover e renomear

| Comando | Função |
|---|---|
| `mv antigo novo` | Renomeia arquivo ou pasta. |
| `mv arquivo destino/` | Move arquivo ou pasta para outro diretório. |
| `cp arquivo destino/` | Copia um arquivo para outro diretório. |
| `cp -r pasta destino/` | Copia uma pasta e todo o seu conteúdo. |

## 1.3 🗑️ Excluir arquivos e pastas

> ⚠️ Cuidado com `rm -rf`: a exclusão é forçada e pode apagar dados sem confirmação.

| Comando | Função |
|---|---|
| `rm arquivo.txt` | Remove um arquivo. |
| `rm -r pasta` | Remove uma pasta e seu conteúdo. |
| `rm -rf pasta` | Remove uma pasta e seu conteúdo forçando a exclusão. |
| `rmdir pasta` | Remove uma pasta vazia. |

## 1.4 📄 Visualização e edição

| Comando | Função |
|---|---|
| `cat arquivo.txt` | Exibe o conteúdo de um arquivo. |
| `nano arquivo.txt` | Abre um arquivo no editor Nano. |
| `code .` | Abre o diretório atual no Visual Studio Code. |
| `code arquivo.txt` | Abre um arquivo específico no Visual Studio Code. |

## 1.5 🔧 Permissões e proprietário

| Comando | Função |
|---|---|
| `chmod +x arquivo.sh` | Adiciona permissão de execução a um arquivo. |
| `sudo chown $USER:$USER arquivo` | Altera o proprietário de um arquivo para o usuário e grupo atuais. |

## 1.6 🖥️ Terminal e sessão

| Comando / atalho | Função |
|---|---|
| `clear` | Limpa a tela do terminal. |
| `Ctrl + L` | Atalho para limpar a tela. |
| `exit` | Encerra a sessão do terminal. |
| `history` | Mostra o histórico de comandos digitados. |
| `man comando` | Mostra o manual de um comando. Ex.: `man ls`. |
| `source ~/.zshrc` | Recarrega as configurações do ZSH. |
| `exec zsh` | Reinicia a sessão do ZSH do zero (ideal após alterar plugins/`PATH`). |

## 1.7 📦 Gerenciamento de pacotes com DNF

No Fedora, o gerenciador de pacotes principal é o **DNF**.

Atualiza os metadados e todos os pacotes do sistema:

```bash
sudo dnf upgrade --refresh -y
```

Instala um pacote:

```bash
sudo dnf install nome-do-pacote -y
```

Remove um pacote:

```bash
sudo dnf remove nome-do-pacote -y
```

Procura um pacote nos repositórios:

```bash
dnf search nome-do-pacote
```

Mostra informações detalhadas de um pacote:

```bash
dnf info nome-do-pacote
```

Lista pacotes instalados (sintaxe **DNF5**, padrão no Fedora 41+):

```bash
dnf list --installed
```

Remove dependências não utilizadas:

```bash
sudo dnf autoremove -y
```

Limpa o cache do DNF:

```bash
sudo dnf clean all
```

### 🔄 Reiniciar e desligar

Reinicia o computador:

```bash
sudo reboot
```

Desliga o computador imediatamente:

```bash
sudo shutdown now
```

### 🖥️ Configurações do GNOME

Define a opacidade do perfil padrão do Ptyxis para 55%:

```bash
gsettings set org.gnome.Ptyxis.Profile:/org/gnome/Ptyxis/Profiles/$(gsettings get org.gnome.Ptyxis default-profile-uuid | tr -d \')/ opacity 0.55
```

Desativa áreas de trabalho dinâmicas:

```bash
gsettings set org.gnome.mutter dynamic-workspaces false
```

Define 5 áreas de trabalho fixas:

```bash
gsettings set org.gnome.desktop.wm.preferences num-workspaces 5
```

Verifica a configuração de áreas dinâmicas:

```bash
gsettings get org.gnome.mutter dynamic-workspaces
```

Verifica a quantidade de áreas de trabalho:

```bash
gsettings get org.gnome.desktop.wm.preferences num-workspaces
```

---

# 2. 📦 Instalação de aplicativos e ferramentas

## 2.1 🧰 Dependências básicas

Atualiza o sistema:

```bash
sudo dnf upgrade --refresh -y
```

Instala utilitários de compilação, download, compactação e ferramentas básicas (inclui `util-linux-user` necessário para `chsh`):

```bash
sudo dnf install -y \
    curl \
    wget \
    git \
    ca-certificates \
    gnupg2 \
    tar \
    unzip \
    util-linux-user \
    gcc \
    gcc-c++ \
    make \
    python3
```

## 2.2 🖥️ Ferramentas do sistema

Estrutura de diretórios em árvore:

```bash
sudo dnf install tree -y
```

Personalização do GNOME:

```bash
sudo dnf install gnome-tweaks -y
```

Gerenciador de extensões do GNOME:

```bash
sudo dnf install gnome-extensions-app -y
```

Informações do sistema e hardware:

```bash
sudo dnf install fastfetch -y
```

Backup do sistema:

```bash
sudo dnf install timeshift -y
```

Efeito Matrix no terminal:

```bash
sudo dnf install cmatrix -y
```

Visualização de áudio:

```bash
sudo dnf install cava -y
```

Monitoramento de processos:

```bash
sudo dnf install htop -y
```

Monitor interativo moderno de recursos via terminal (substituto recomendado para o antigo `gtop`):

```bash
sudo dnf install btop -y
```

Buscador interativo *fuzzy* no terminal (necessário para ativar o plugin `fzf-tab` no ZSH):

```bash
sudo dnf install fzf -y
```

Gerenciador de partições de disco:

```bash
sudo dnf install gparted -y
```

## 2.3 🟢 Node.js e npm

Instala Node.js e npm dos repositórios oficiais do Fedora:

```bash
sudo dnf install nodejs npm -y
```

Verifica a versão do Node.js:

```bash
node -v
```

Verifica a versão do npm:

```bash
npm -v
```

## 2.4 🚀 Antigravity CLI (agy)

O **Antigravity CLI** (`agy`) é o assistente inteligente avançado de terminal e desenvolvimento.

Instala o Antigravity CLI via HTTPS seguro:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://antigravity.google/cli/install.sh | bash
```

Adiciona os binários locais ao `PATH` do Zsh:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
```

Recarrega a configuração do Zsh:

```bash
source ~/.zshrc
```

Verifica a instalação:

```bash
agy --version
```

## 2.5 🧑‍💻 Visual Studio Code

### Instalação pelo repositório RPM oficial da Microsoft

Importa a chave GPG oficial da Microsoft:

```bash
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
```

Adiciona o repositório do VS Code compatível com DNF5 (`type=rpm-md`):

```bash
sudo tee /etc/yum.repos.d/vscode.repo > /dev/null <<'EOF'
[code]
name=Visual Studio Code
baseurl=https://packages.microsoft.com/yumrepos/vscode
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://packages.microsoft.com/keys/microsoft.asc
EOF
```

Verifica atualizações e atualiza metadados no DNF5 (código de saída `100` indica que há atualizações disponíveis):

```bash
sudo dnf check-upgrade
```

Instala o VS Code:

```bash
sudo dnf install code -y
```

Verifica a versão instalada:

```bash
code --version
```

## 2.6 🔀 Meld e Sublime Merge

Instala o Meld (oficial):

```bash
sudo dnf install meld -y
```

> Para o Sublime Merge no Fedora, você pode utilizar o repositório RPM oficial da Sublime ou instalar via Flatpak/tarball.

## 2.7 🐳 Docker Engine e Docker Compose

Remove eventuais versões conflitantes antigas:

```bash
sudo dnf remove -y \
    docker \
    docker-client \
    docker-client-latest \
    docker-common \
    docker-latest \
    docker-latest-logrotate \
    docker-logrotate \
    docker-selinux \
    docker-engine-selinux \
    docker-engine
```

Adiciona o repositório oficial do Docker (sintaxe **DNF5**, padrão no Fedora 41+; em versões anteriores use `sudo dnf config-manager --add-repo ...`):

```bash
sudo dnf config-manager addrepo --from-repofile=https://download.docker.com/linux/fedora/docker-ce.repo
```

Instala Docker Engine, CLI, containerd, Buildx e Compose:

```bash
sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
```

Habilita e inicia o serviço do Docker:

```bash
sudo systemctl enable --now docker
```

Verifica a versão do Docker:

```bash
docker --version
```

Verifica a versão do Docker Compose:

```bash
docker compose version
```

Testa a execução do Docker:

```bash
sudo docker run hello-world
```

Adiciona seu usuário ao grupo `docker` para executar sem `sudo`:

```bash
sudo usermod -aG docker "$USER"
```

> Após adicionar seu usuário ao grupo `docker`, encerre a sessão ou execute `newgrp docker` para aplicar a alteração.

## 2.8 💬 Discord

No Fedora, a opção mais prática e mantida para o Discord é o **Flatpak** via Flathub.

Instala o Discord pelo Flathub:

```bash
flatpak install flathub com.discordapp.Discord -y
```

Executa o Discord:

```bash
flatpak run com.discordapp.Discord
```

## 2.9 ☕ Java / OpenJDK

Instala o OpenJDK 21 LTS (ou substitua pelo pacote `java-latest-openjdk-devel` caso queira a versão mais recente):

```bash
sudo dnf install java-21-openjdk-devel -y
```

Verifica a versão do runtime Java:

```bash
java --version
```

Verifica a versão do compilador `javac`:

```bash
javac --version
```

Verifica o caminho do executável `java`:

```bash
command -v java
```

Verifica o caminho do executável `javac`:

```bash
command -v javac
```

Resolve o caminho real do binário Java:

```bash
readlink -f "$(command -v java)"
```

## 2.10 🐍 Anaconda

Atualiza o sistema:

```bash
sudo dnf upgrade --refresh -y
```

Instala as dependências do instalador:

```bash
sudo dnf install -y curl wget bzip2 ca-certificates
```

Vai para a pasta `Downloads`:

```bash
cd ~/Downloads
```

Baixa o instalador oficial do Anaconda (substitua a versão se houver lançamento mais recente):

```bash
curl --proto '=https' --tlsv1.2 -fLo Anaconda3-latest.sh https://repo.anaconda.com/archive/Anaconda3-2026.07-1-Linux-x86_64.sh
```

Verifica o hash SHA-256 do instalador antes de executar (compare com o hash oficial da Anaconda):

```bash
sha256sum Anaconda3-latest.sh
```

Executa o instalador interativo:

```bash
bash Anaconda3-latest.sh
```

> 💡 **Performance com ZSH:** se você usa o [`dotfiles/.zshrc`](../dotfiles/.zshrc) deste repositório (que já traz *lazy-loading* automático para o Conda), **não execute `conda init zsh`** — ele adiciona um hook síncrono que desacelera a abertura do terminal. Use `conda init zsh` apenas se não utilizar o `.zshrc` do repositório.

Inicializa o Conda para Zsh (apenas se não usar o *lazy-loading* do `dotfiles/.zshrc`):

```bash
~/anaconda3/bin/conda init zsh
```

Aplica as alterações no shell atual:

```bash
source ~/.zshrc
```

Desativa a ativação automática do ambiente `base` (no Conda 26.5+, `auto_activate` substitui o alias legado `auto_activate_base`):

```bash
~/anaconda3/bin/conda config --set auto_activate false
```

Desativa o ambiente `base` da sessão atual:

```bash
conda deactivate
```

Verifica a versão do Conda:

```bash
conda --version
```

Exibe o diretório base do Conda:

```bash
conda info --base
```

## 2.11 📦 Flatpak

O Fedora Workstation já vem com o Flatpak integrado por padrão. Ative o Flathub para acessar todo o repositório:

Garante que o pacote Flatpak está instalado:

```bash
sudo dnf install flatpak -y
```

Adiciona o repositório oficial Flathub:

```bash
sudo flatpak remote-add --if-not-exists flathub \
    https://flathub.org/repo/flathub.flatpakrepo
```

Lista os repositórios configurados:

```bash
flatpak remotes
```

### Apps Flatpak recomendados

Discord:

```bash
flatpak install flathub com.discordapp.Discord -y
```

OBS Studio:

```bash
flatpak install flathub com.obsproject.Studio -y
```

IntelliJ IDEA (ou gerencie pela JetBrains Toolbox na seção 2.15):

```bash
flatpak install flathub com.jetbrains.IntelliJ-IDEA-Community -y
```

PyCharm (versão unificada / Community no Flathub):

```bash
flatpak install flathub com.jetbrains.PyCharm-Community -y
```

CLion:

```bash
flatpak install flathub com.jetbrains.CLion -y
```

PhpStorm:

```bash
flatpak install flathub com.jetbrains.PhpStorm -y
```

Android Studio:

```bash
flatpak install flathub com.google.AndroidStudio -y
```

## 2.12 🎥 OBS Studio

Instala o OBS Studio pelo Flathub (recomendado no Fedora):

```bash
flatpak install flathub com.obsproject.Studio -y
```

Executa o OBS Studio:

```bash
flatpak run com.obsproject.Studio
```

## 2.13 🧲 qBittorrent

### Opção 1: Via repositórios oficiais (DNF)

Instala o qBittorrent pelo DNF:

```bash
sudo dnf install qbittorrent -y
```

Verifica a versão instalada:

```bash
qbittorrent --version
```

### Opção 2: Via Flatpak (Flathub)

Instala o qBittorrent pelo Flathub:

```bash
flatpak install flathub org.qbittorrent.qBittorrent -y
```

Executa via Flatpak:

```bash
flatpak run org.qbittorrent.qBittorrent
```

## 2.14 🛠️ Bootloader e `grubby` (substituindo o GRUB Customizer)

> [!WARNING]
> **GRUB Customizer não recomendado no Fedora (BLS):** O Fedora utiliza **Boot Loader Specification (BLS)** por padrão (`/boot/loader/entries/*.conf`). O `grub-customizer` frequentemente quebra esse modelo após atualizações de kernel e foi removido/desencorajado na maioria das configurações modernas.

Para inspecionar e gerenciar entradas de kernel com segurança no Fedora, utilize o utilitário nativo `grubby`:

```bash
sudo grubby --info=ALL
```

Para ajustes visuais ou de configuração do `/etc/default/grub`, siga a **Seção 4** com backup prévio.

## 2.15 🧰 JetBrains Toolbox

Acessa a pasta `Downloads`:

```bash
cd ~/Downloads
```

Baixa a versão mais recente do JetBrains Toolbox pelo endpoint oficial:

```bash
curl --proto '=https' --tlsv1.2 -fLo jetbrains-toolbox.tar.gz "https://data.services.jetbrains.com/products/download?platform=linux&code=TBA"
```

Extrai o pacote compactado:

```bash
tar -xzf jetbrains-toolbox.tar.gz
```

Remove o arquivo `.tar.gz` baixado:

```bash
rm -f jetbrains-toolbox.tar.gz
```

Executa o JetBrains Toolbox (substitua `<VERSAO>` pela pasta extraída):

```bash
./jetbrains-toolbox-<VERSAO>/bin/jetbrains-toolbox
```

## 2.16 📱 Android Studio

### Opção Flatpak:

```bash
flatpak install flathub com.google.AndroidStudio -y
```

Na primeira inicialização, instale:
- Android SDK
- Android SDK Command-line Tools
- Android Emulator
- Android SDK Platform Tools

## 2.17 🔧 Git + SSH + GitHub

### Criar/configurar uma chave SSH

Verifica se já existem chaves SSH:

```bash
ls -la ~/.ssh
```

Cria uma nova chave SSH Ed25519:

```bash
ssh-keygen -t ed25519 -C "SEU_EMAIL_REAL"
```

Inicia o agente SSH:

```bash
eval "$(ssh-agent -s)"
```

Adiciona a chave privada ao agente SSH:

```bash
ssh-add ~/.ssh/id_ed25519
```

Exibe a chave pública para copiar no GitHub:

```bash
cat ~/.ssh/id_ed25519.pub
```

No GitHub:
1. Acesse **Settings → SSH and GPG keys → New SSH key**.
2. Em **Title**, dê um nome para o computador (ex: `Fedora-Laptop`).
3. Em **Key type**, marque `Authentication Key`.
4. Cole o conteúdo de `~/.ssh/id_ed25519.pub`.
5. Clique em **Add SSH key**.

### Testar a conexão

```bash
ssh -T git@github.com
```

### Configurar identidade global do Git

Define seu nome global no Git:

```bash
git config --global user.name "SEU NOME"
```

Define seu e-mail global no Git:

```bash
git config --global user.email "SEU_EMAIL_REAL"
```

Verifica a configuração global aplicada:

```bash
git config --global --list
```

### Configurar repositório para SSH

Entra no diretório do projeto:

```bash
cd CAMINHO/DO/SEU/REPOSITORIO
```

Altera o remoto `origin` para usar SSH:

```bash
git remote set-url origin git@github.com:USUARIO/REPOSITORIO.git
```

Confirma as URLs configuradas:

```bash
git remote -v
```

---

# 3. 🐚 Instalação e configuração do ZSH

## 3.1 Instalar ZSH

Instala o ZSH:

```bash
sudo dnf install zsh -y
```

Verifica a versão:

```bash
zsh --version
```

Define o ZSH como shell padrão:

```bash
chsh -s "$(command -v zsh)"
```

> Encerre a sessão e faça login novamente para ativar o ZSH.

## 3.2 Instalar Curl e Git

```bash
sudo dnf install curl git -y
```

## 3.3 Instalar Oh My Zsh

```bash
sh -c "$(curl --proto '=https' --tlsv1.2 -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

## 3.4 Instalar plugins

> 💡 **Nota:** Esta etapa é **opcional** se você utilizar o **Zinit** (Seções 3.5 e 3.7). Evite ativar o mesmo plugin simultaneamente no Oh My Zsh e no Zinit.

Syntax Highlighting:

```bash
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
```

Autosuggestions:

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
```

## 3.5 Instalar Zinit

```bash
bash -c "$(curl --proto '=https' --tlsv1.2 -fsSL https://raw.githubusercontent.com/zdharma-continuum/zinit/HEAD/scripts/install.sh)"
```

## 3.6 Instalar Starship Prompt

Instala o Starship Prompt:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://starship.rs/install.sh | sh
```

Verifica a instalação:

```bash
starship --version
```

## 3.7 Configurar o `~/.zshrc`

Edite o arquivo:

```bash
nano ~/.zshrc
```

Adicione ao final:

```zsh
### Histórico Resiliente

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_FCNTL_LOCK
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_SAVE_NO_DUPS
setopt SHARE_HISTORY

### Plugins via Zinit (Turbo Mode)

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [[ -f "${ZINIT_HOME}/zinit.zsh" ]]; then
    source "${ZINIT_HOME}/zinit.zsh"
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

### Starship Prompt

(( $+commands[starship] )) && eval "$(starship init zsh)"

### PATH Limpo & Lazy-Loading (NVM, Conda e SDKMAN)

typeset -U path PATH
export NVM_DIR="$HOME/.nvm"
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
```

Recarrega as configurações:

```bash
source ~/.zshrc
```

Ou reinicie a sessão do ZSH do zero (recomendado após alterar plugins, `PATH` ou ao migrar do Bash):

```bash
exec zsh
```

## 3.8 🔤 Nerd Font (JetBrains Mono)

Cria a pasta de fontes do usuário:

```bash
mkdir -p ~/.local/share/fonts
```

Entra na pasta:

```bash
cd ~/.local/share/fonts
```

Baixa a JetBrains Mono Nerd Font via HTTPS seguro:

```bash
curl --proto '=https' --tlsv1.2 -fLO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
```

Extrai:

```bash
unzip -o JetBrainsMono.zip
```

Remove o arquivo compactado após extrair:

```bash
rm -f JetBrainsMono.zip
```

Atualiza o cache de fontes:

```bash
fc-cache -fv
```

Configure o emulador de terminal com **`JetBrainsMono Nerd Font`** — evite selecionar a `JetBrains Mono` padrão, pois ela não possui os ícones Nerd Font e quebra símbolos do Starship.

Para aplicar direto via linha de comando no **Ptyxis** (padrão no Fedora Workstation):

```bash
gsettings set org.gnome.Ptyxis font-name 'JetBrainsMono Nerd Font 10'
```

## 3.9 ⭐ Configurar o Starship

Cria a pasta de configuração:

```bash
mkdir -p ~/.config
```

Cria e edita o arquivo `~/.config/starship.toml`:

```bash
nano ~/.config/starship.toml
```

### Tema original

```toml
command_timeout = 1000

format = """
[░▒▓](#a3aed2)\
[  ](bg:#a3aed2 fg:#090c0c)\
[](bg:#769ff0 fg:#a3aed2)\
$directory\
[](fg:#769ff0 bg:#394260)\
$git_branch\
$git_status\
[](fg:#394260 bg:#212736)\
$nodejs\
$rust\
$golang\
$php\
[](fg:#212736 bg:#1d2230)\
$time\
[ ](fg:#1d2230)\
\n$character"""

[directory]
style = "fg:#e3e5e5 bg:#769ff0"
format = "[ $path ]($style)"
truncation_length = 3
truncation_symbol = "…/"

[directory.substitutions]
"Documents" = "󰈙 "
"Downloads" = " "
"Music" = " "
"Pictures" = " "

[git_branch]
symbol = ""
style = "bg:#394260"
format = '[[ $symbol $branch ](fg:#769ff0 bg:#394260)]($style)'

[git_status]
style = "bg:#394260"
format = '[[($all_status$ahead_behind )](fg:#769ff0 bg:#394260)]($style)'

[nodejs]
symbol = ""
style = "bg:#212736"
format = '[[ $symbol ($version) ](fg:#769ff0 bg:#212736)]($style)'

[rust]
symbol = ""
style = "bg:#212736"
format = '[[ $symbol ($version) ](fg:#769ff0 bg:#212736)]($style)'

[golang]
symbol = ""
style = "bg:#212736"
format = '[[ $symbol ($version) ](fg:#769ff0 bg:#212736)]($style)'

[php]
symbol = ""
style = "bg:#212736"
format = '[[ $symbol ($version) ](fg:#769ff0 bg:#212736)]($style)'

[time]
disabled = false
time_format = "%R"
style = "bg:#1d2230"
format = '[[  $time ](fg:#a0a9cb bg:#1d2230)]($style)'
```

### Tema azul alternativo

```toml
format = """
[░▒▓](#021644)\
[   ](bg:#021644 fg:#E6ECFF)\
[](bg:#0A2A66 fg:#021644)\
$directory\
[](fg:#0A2A66 bg:#0F2F73)\
$git_branch\
$git_status\
[](fg:#0F2F73 bg:#081D4A)\
$nodejs\
$rust\
$golang\
$php\
[](fg:#081D4A bg:#061738)\
$time\
[ ](fg:#061738)\
\n$character"""

[directory]
style = "fg:#E6ECFF bg:#0A2A66"
format = "[ $path ]($style)"
truncation_length = 3
truncation_symbol = "…/"

[directory.substitutions]
"Documents" = "󰈙 "
"Downloads" = " "
"Music" = " "
"Pictures" = " "

[git_branch]
symbol = ""
style = "bg:#0F2F73"
format = '[[ $symbol $branch ](fg:#8FB3FF bg:#0F2F73)]($style)'

[git_status]
style = "bg:#0F2F73"
format = '[[($all_status$ahead_behind )](fg:#8FB3FF bg:#0F2F73)]($style)'

[nodejs]
symbol = ""
style = "bg:#081D4A"
format = '[[ $symbol ($version) ](fg:#8FB3FF bg:#081D4A)]($style)'

[rust]
symbol = ""
style = "bg:#081D4A"
format = '[[ $symbol ($version) ](fg:#8FB3FF bg:#081D4A)]($style)'

[golang]
symbol = ""
style = "bg:#081D4A"
format = '[[ $symbol ($version) ](fg:#8FB3FF bg:#081D4A)]($style)'

[php]
symbol = ""
style = "bg:#081D4A"
format = '[[ $symbol ($version) ](fg:#8FB3FF bg:#081D4A)]($style)'

[time]
disabled = false
time_format = "%R"
style = "bg:#061738"
format = '[[  $time ](fg:#C6D4FF bg:#061738)]($style)'
```

---

## 📌 Observações finais

Este guia fornece uma base atualizada e robusta para o ambiente **Fedora Linux**, alinhada com as melhores práticas para desenvolvimento de software no ecossistema Red Hat.

---

# 4. 🎨 Guia Completo — GRUB + Tema Vimix (Fedora Linux)

> **Ambiente de Referência:** Fedora Linux / RHEL e derivados.

> [!NOTE]
> **Boot Loader Specification (BLS) no Fedora:**
> O Fedora moderno utiliza **BLS** (`GRUB_ENABLE_BLSCFG=true` em `/etc/default/grub`), armazenando as entradas de kernel em `/boot/loader/entries/*.conf` em vez de blocos `menuentry` estáticos gerados pelo `10_linux` dentro de `/boot/grub2/grub.cfg`. Caso utilize BLS ativo, personalize entradas e parâmetros do kernel com `sudo grubby` antes de recorrer à edição manual do `10_linux`.

> [!WARNING]
> **Aviso Importante & Gestão de Risco:**
> Esta seção de customização do GRUB e instalação do tema Vimix **não é estritamente necessária** para o funcionamento do sistema operacional ou para a configuração do ambiente de desenvolvimento. Trata-se de uma alteração estética e de organização avançada do bootloader.
> 
> **Riscos envolvidos:**
> - **Incapacidade de Inicialização (*Boot Loop* / Tela Preta):** Editar scripts em `/etc/grub.d/` (como o `10_linux`) ou alterar parâmetros como `GRUB_GFXMODE` pode impedir o carregamento do menu gráfico ou do próprio kernel.
> - **Perda de Opções de Recuperação (*Recovery Mode*):** A remoção de submenus de kernels adicionais e do *Recovery Mode* elimina as vias padrão de contingência do sistema caso ocorra uma falha após atualização de drivers de vídeo ou do kernel.
> - **Acesso Restrito ao Firmware:** Desabilitar a entrada `30_uefi-firmware` remove o atalho para as configurações de BIOS/UEFI diretamente pelo menu do GRUB.
> - **Remoção Incorreta de Kernels:** Remover pacotes de kernel ativos via DNF sem verificar a versão em uso (`uname -r`) pode deixar o sistema inoperante.
> 
> 💡 **Recomendação:** Crie o backup recomendado (Passo 1), execute todas as verificações antes do *reboot* e tenha um pendrive de boot (*Live USB*) à mão para eventuais recuperações via `chroot`.

---

### 1. Criar backup do GRUB

Cria o diretório de backup:

```bash
mkdir -p ~/backup-grub
```

Faz backup do arquivo `/etc/default/grub`:

```bash
sudo cp -a /etc/default/grub ~/backup-grub/grub
```

Faz backup do `/boot/grub2/grub.cfg` (ou do caminho EFI se necessário):

```bash
sudo cp -a /boot/grub2/grub.cfg ~/backup-grub/grub.cfg 2>/dev/null || sudo cp -a /boot/efi/EFI/fedora/grub.cfg ~/backup-grub/grub.cfg
```

Faz backup dos scripts em `/etc/grub.d`:

```bash
sudo cp -a /etc/grub.d ~/backup-grub/grub.d
```

### 2. Verificar o backup

```bash
ls -lah ~/backup-grub
```

### 3. Atualizar o GRUB antes da instalação do tema

```bash
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

### 4. Verificar se o Windows está sendo detectado

```bash
sudo grep -i "windows" /boot/grub2/grub.cfg
```

### 5. Obter e acessar o diretório do tema

Clona o repositório oficial do `grub2-themes`:

```bash
git clone https://github.com/vinceliuice/grub2-themes.git ~/grub2-themes
```

Entra no diretório do tema:

```bash
cd ~/grub2-themes
```

### 6. Verificar o repositório

Verifica o status do repositório:

```bash
git status
```

Verifica os remotos configurados:

```bash
git remote -v
```

### 7. Verificar as opções do instalador

```bash
./install.sh --help
```

### 8. Instalar o ImageMagick
> Necessário para o processamento das imagens do tema.

```bash
sudo dnf install -y imagemagick
```

### 9. Confirmar a instalação do ImageMagick

```bash
magick --version
```

### 10. Verificar a pasta de temas

```bash
ls -lah /usr/share/grub/themes
```

### 11. Instalar o Tema Vimix
> **Opções utilizadas:** `vimix` (tema escolhido), `color` (ícones coloridos), `1080p` (resolução).

```bash
sudo ./install.sh -t vimix -i color -s 1080p
```

> ⚠️ **Raiz `/` criptografada (LUKS/LVM) com `/boot` separado:** o GRUB não lê `/usr/share/grub/themes` antes de descriptografar `/`. Use a flag `-b` para instalar diretamente em `/boot/grub2/themes/vimix`:

```bash
sudo ./install.sh -b -t vimix -i color -s 1080p
```

### 12. Confirmar a configuração criada pelo tema

```bash
grep -E '^(GRUB_DEFAULT|GRUB_TIMEOUT_STYLE|GRUB_TIMEOUT|GRUB_THEME|GRUB_GFXMODE|GRUB_CMDLINE_LINUX_DEFAULT|GRUB_CMDLINE_LINUX)=' /etc/default/grub
```

### 13. Verificar os arquivos do Tema Vimix
> Caso tenha usado `-b`, verifique `/boot/grub2/themes/vimix`.

```bash
ls -lah /usr/share/grub/themes/vimix
```

### 14. Limpar entradas e ajustar tempo de boot via `/etc/default/grub` (recomendado)
> 💡 **Método seguro (dispensa editar `/etc/grub.d/10_linux`):** as diretivas nativas em `/etc/default/grub` removem submenus, recovery e Memtest86+, habilitam a detecção do Windows em dual boot e não são sobrescritas por atualizações do GRUB.

```bash
sudo vim /etc/default/grub
```

Adicionar/manter as linhas:
```env
GRUB_DEFAULT=0
GRUB_TIMEOUT_STYLE=menu
GRUB_TIMEOUT=30
GRUB_DISABLE_OS_PROBER=false
GRUB_DISABLE_SUBMENU=y
GRUB_DISABLE_RECOVERY="true"
GRUB_DISABLE_MEMTEST=true
```

### 15. Desabilitar "UEFI Firmware Settings" (opcional)

```bash
sudo chmod -x /etc/grub.d/30_uefi-firmware
```

Confirmar permissões (`-rw-r--r--`):

```bash
ls -l /etc/grub.d/30_uefi-firmware
```

### 16. Alternativa avançada: editar `/etc/grub.d/10_linux` (opcional)
> Use apenas se não utilizar BLS nem `GRUB_DISABLE_SUBMENU=y` acima.

Criar backup específico do `10_linux`:

```bash
sudo cp -a /etc/grub.d/10_linux /etc/grub.d/10_linux.vimix-backup
```

Impedir que o backup seja executado pelo GRUB:

```bash
sudo chmod -x /etc/grub.d/10_linux.vimix-backup
```

Confirmar permissões dos scripts:

```bash
ls -l /etc/grub.d/10_linux*
```

Editar `/etc/grub.d/10_linux`:

```bash
sudo vim /etc/grub.d/10_linux
```

Substituir o bloco final que criava o submenu e Recovery Mode por:

```sh
if [ "x$is_top_level" = xtrue ]; then
  linux_entry "${OS}" "${version}" simple \
              "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
  is_top_level=false
fi

done

echo "$title_correction_code"
```

Confirmar o final do `10_linux`:

```bash
tail -n 30 /etc/grub.d/10_linux
```

### 17. Verificar os parâmetros finais do GRUB

```bash
grep -E '^(GRUB_DEFAULT|GRUB_TIMEOUT_STYLE|GRUB_TIMEOUT|GRUB_DISABLE_OS_PROBER|GRUB_DISABLE_SUBMENU|GRUB_DISABLE_RECOVERY|GRUB_DISABLE_MEMTEST|GRUB_THEME|GRUB_GFXMODE|GRUB_CMDLINE_LINUX_DEFAULT|GRUB_CMDLINE_LINUX)=' /etc/default/grub
```

### 18. Verificar e limpar kernels antigos (DNF / RPM)

Verificar o kernel atual:

```bash
uname -r
```

Verificar os kernels instalados:

```bash
rpm -qa | grep -E 'kernel-core|kernel-modules'
```

Remover kernels antigos (se necessário):

```bash
sudo dnf remove kernel-core-VERSION kernel-modules-VERSION
```

Limpar dependências desnecessárias:

```bash
sudo dnf autoremove -y
```

Confirmar imagens no `/boot`:

```bash
ls -lah /boot | grep -E 'vmlinuz|initramfs'
```

### 19. Gerar a configuração final e validar entradas (Fedora)

```bash
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

Verificar as entradas do menu:

```bash
sudo grep -E "^(menuentry|submenu)" /boot/grub2/grub.cfg
```

Confirmar remoção de submenus e recovery:

```bash
sudo grep -F "recovery" /boot/grub2/grub.cfg
```

Confirmar ativação do Tema Vimix (`/usr/share/grub/themes/vimix` ou `/boot/grub2/themes/vimix`):

```bash
grep -E '^GRUB_THEME=' /etc/default/grub
```

### 20. Reiniciar o sistema
> ⚠️ **Executar somente depois de todas as verificações acima.**

```bash
sudo reboot
```

