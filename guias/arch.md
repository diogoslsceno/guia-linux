# 🏹 GuiaLinuxArch

> Guia pessoal de comandos e configurações para **Arch Linux** e suas distribuições derivadas (ex: EndeavourOS, Manjaro, Garuda Linux).
>
> ⚠️ **Atenção:** o Arch Linux é uma distribuição *rolling-release*. Sempre execute uma atualização completa do sistema antes de instalar novos pacotes e leia os avisos oficiais do Arch Linux ao atualizar.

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

## 1.7 📦 Gerenciamento de pacotes com Pacman & AUR (Yay)

No Arch Linux, o gerenciador oficial de pacotes é o **Pacman**. Para pacotes comunitários no **AUR (Arch User Repository)**, utiliza-se um helper como o **Yay** ou **Paru**.

Atualiza os repositórios e todo o sistema (Rolling Release):

```bash
sudo pacman -Syu
```

Instala um pacote dos repositórios oficiais (sem reinstalar se já estiver atualizado):

```bash
sudo pacman -S --needed nome-do-pacote
```

Remove um pacote e suas dependências não utilizadas:

```bash
sudo pacman -Rns nome-do-pacote
```

Pesquisa um pacote nos repositórios oficiais:

```bash
pacman -Ss nome-do-pacote
```

Mostra informações detalhadas de um pacote:

```bash
pacman -Si nome-do-pacote
```

Lista pacotes instalados explicitamente:

```bash
pacman -Qe
```

Remove pacotes órfãos (dependências não utilizadas por nenhum app; passa `--noconfirm` pois `-Rns -` lê os nomes pela entrada padrão):

```bash
pacman -Qtdq | sudo pacman -Rns --noconfirm -
```

Limpa a cache de pacotes antigos do `pacman`:

```bash
sudo pacman -Sc
```

> [!IMPORTANT]
> **Boas práticas no Arch Linux (Rolling Release):**
> - Sempre execute `sudo pacman -Syu` antes de instalar novos pacotes para evitar *partial upgrades* (atualizações parciais não suportadas).
> - Nunca passe `--noconfirm` ao `yay` ao instalar pacotes do AUR: revise sempre o `PKGBUILD` antes de confirmar a compilação.

### 📦 Instalando e configurando o Helper AUR (Yay)

Instala dependências de compilação:

```bash
sudo pacman -Syu --needed base-devel git
```

Acessa a pasta `Downloads`:

```bash
cd ~/Downloads
```

Clona o repositório oficial do `yay`:

```bash
git clone https://aur.archlinux.org/yay.git
```

Entra na pasta clonada:

```bash
cd yay
```

Compila e instala o `yay`:

```bash
makepkg -si
```

Verifica a instalação do `yay`:

```bash
yay --version
```

Atualiza todo o sistema + pacotes do AUR:

```bash
yay -Syu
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

Verifica o número de áreas de trabalho:

```bash
gsettings get org.gnome.desktop.wm.preferences num-workspaces
```

---

# 2. 📦 Instalação de aplicativos e ferramentas

## 2.1 🧰 Dependências básicas

Sincroniza e atualiza o sistema antes de instalar novos pacotes:

```bash
sudo pacman -Syu
```

Instala utilitários de compilação, download, compactação e Python:

```bash
sudo pacman -S --needed \
    curl \
    wget \
    git \
    base-devel \
    ca-certificates \
    gnupg \
    tar \
    unzip \
    python
```

## 2.2 🖥️ Ferramentas do sistema

Estrutura de diretórios em formato de árvore:

```bash
sudo pacman -S --needed tree
```

Personalização do GNOME:

```bash
sudo pacman -S --needed gnome-tweaks
```

Integração de extensões do GNOME com o navegador:

```bash
sudo pacman -S --needed gnome-browser-connector
```

Gerenciador de extensões do GNOME:

```bash
sudo pacman -S --needed extension-manager
```

Informações do sistema e hardware:

```bash
sudo pacman -S --needed fastfetch
```

Backup do sistema:

```bash
sudo pacman -S --needed timeshift
```

Efeito Matrix no terminal:

```bash
sudo pacman -S --needed cmatrix
```

Visualizador de áudio:

```bash
sudo pacman -S --needed cava
```

Monitoramento de processos:

```bash
sudo pacman -S --needed htop
```

Monitor interativo moderno de recursos via terminal (substituto recomendado para o antigo `gtop`):

```bash
sudo pacman -S --needed btop
```

Buscador interativo *fuzzy* no terminal (necessário para ativar o plugin `fzf-tab` no ZSH):

```bash
sudo pacman -S --needed fzf
```

Gerenciador de partições:

```bash
sudo pacman -S --needed gparted
```

## 2.3 🟢 Node.js e npm

Instala Node.js e npm dos repositórios oficiais do Arch:

```bash
sudo pacman -S --needed nodejs npm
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

### Opção 1: Code - OSS (Repositório Oficial Arch)

```bash
sudo pacman -S --needed code
```

### Opção 2: Visual Studio Code Oficial (Proprietário via AUR)

Instala o binário oficial da Microsoft via `yay` (revise o PKGBUILD quando solicitado):

```bash
yay -S visual-studio-code-bin
```

Verifica a versão instalada:

```bash
code --version
```

## 2.6 🔀 Meld e Sublime Merge

Instala o Meld (oficial):

```bash
sudo pacman -S --needed meld
```

Instala o Sublime Merge (via AUR):

```bash
yay -S sublime-merge
```

## 2.7 🐳 Docker e Docker Compose

Instala Docker e Docker Compose dos repositórios oficiais:

```bash
sudo pacman -S --needed docker docker-compose
```

Inicia e habilita o serviço do Docker:

```bash
sudo systemctl enable --now docker.service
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

Permite executar Docker sem necessidade de `sudo`:

```bash
sudo usermod -aG docker "$USER"
```

> Após adicionar seu usuário ao grupo `docker`, encerre a sessão do usuário ou rode `newgrp docker` para aplicar o grupo.

## 2.8 💬 Discord

No Arch Linux, o Discord está disponível diretamente no repositório oficial.

Instala o Discord oficial:

```bash
sudo pacman -S --needed discord
```

Verifica a versão instalada:

```bash
discord --version
```

## 2.9 ☕ Java / OpenJDK

No Arch Linux, o Java é gerenciado facilmente via `archlinux-java`.

Instala o OpenJDK 21 LTS (ou `jdk-openjdk` para a versão mais recente):

```bash
sudo pacman -S --needed jdk21-openjdk
```

Verifica todas as versões de Java instaladas no sistema:

```bash
archlinux-java status
```

Define o Java 21 como a versão padrão do sistema:

```bash
sudo archlinux-java set java-21-openjdk
```

Verifica o runtime Java:

```bash
java --version
```

Verifica o compilador `javac`:

```bash
javac --version
```

## 2.10 🐍 Anaconda

Atualiza o sistema:

```bash
sudo pacman -Syu
```

Acessa a pasta `Downloads`:

```bash
cd ~/Downloads
```

Baixa o instalador oficial do Anaconda (substitua a versão caso haja lançamento mais recente):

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

Aplica as alterações no terminal atual:

```bash
source ~/.zshrc
```

Desativa a inicialização automática do ambiente `base` (no Conda 26.5+, `auto_activate` substitui o alias legado `auto_activate_base`):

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

Instala o Flatpak:

```bash
sudo pacman -S --needed flatpak
```

Adiciona o repositório oficial Flathub:

```bash
sudo flatpak remote-add --if-not-exists flathub \
    https://flathub.org/repo/flathub.flatpakrepo
```

Verifica os repositórios ativados:

```bash
flatpak remotes
```

### Apps Flatpak (Opcional)

IntelliJ IDEA Community:

```bash
flatpak install flathub com.jetbrains.IntelliJ-IDEA-Community -y
```

PyCharm Community:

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

## 2.12 🧰 JetBrains Toolbox

No Arch Linux, você pode instalar o JetBrains Toolbox diretamente via AUR ou pelo site oficial.

### Opção 1: Via AUR (Yay)

```bash
yay -S jetbrains-toolbox
```

### Opção 2: Download Oficial

Acessa a pasta `Downloads`:

```bash
cd ~/Downloads
```

Baixa a versão mais recente do JetBrains Toolbox pelo endpoint oficial:

```bash
curl --proto '=https' --tlsv1.2 -fLo jetbrains-toolbox.tar.gz "https://data.services.jetbrains.com/products/download?platform=linux&code=TBA"
```

Extrai o arquivo baixado:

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

Pelo Toolbox, você pode instalar e gerenciar com facilidade:
- IntelliJ IDEA
- PyCharm
- CLion
- PhpStorm

## 2.13 📱 Android Studio

### Opção 1: Via AUR (Recomendado no Arch)

```bash
yay -S android-studio
```

### Opção 2: Download Oficial Tarball

Acessa a pasta `Downloads`:

```bash
cd ~/Downloads
```

Baixa o tarball oficial (consulte a versão mais recente em `https://developer.android.com/studio` e substitua `<VERSAO>`):

```bash
curl --proto '=https' --tlsv1.2 -fLo android-studio.tar.gz "https://redirector.gvt1.com/edgedl/android/studio/install/<VERSAO>/android-studio-<VERSAO>-linux.tar.gz"
```

Cria a pasta de instalação em `/opt`:

```bash
sudo mkdir -p /opt/android-studio
```

Extrai o pacote para `/opt/android-studio`:

```bash
sudo tar -xzf android-studio.tar.gz -C /opt/android-studio --strip-components=1
```

Remove o arquivo `.tar.gz` temporário:

```bash
rm -f android-studio.tar.gz
```

Cria o link simbólico global:

```bash
sudo ln -sf /opt/android-studio/bin/studio /usr/local/bin/android-studio
```

Executa o Android Studio:

```bash
android-studio
```

Na primeira inicialização, certifique-se de marcar e instalar:
- Android SDK
- Android SDK Command-line Tools
- Android Emulator
- Android SDK Platform Tools

## 2.14 🎥 OBS Studio

Instala o OBS Studio dos repositórios oficiais do Arch:

```bash
sudo pacman -S --needed obs-studio
```

Verifica a versão instalada:

```bash
obs --version
```

## 2.15 🧲 qBittorrent

### Opção 1: Via repositórios oficiais (Pacman)

Instala o qBittorrent oficial dos repositórios do Arch:

```bash
sudo pacman -S --needed qbittorrent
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

## 2.16 🛠️ Customização do Bootloader (substituindo o GRUB Customizer)

> [!WARNING]
> **GRUB Customizer não recomendado no Arch Linux:** O `grub-customizer` gera scripts customizados em `/etc/grub.d/` que conflitam com atualizações frequentes dos pacotes `grub` e kernels do Arch.

Para configurar timeout, tema ou parâmetros do GRUB com segurança no Arch Linux, edite `/etc/default/grub` diretamente e regenere com `grub-mkconfig`, conforme detalhado na **Seção 4** deste guia.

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
2. Em **Title**, dê um nome para o computador (ex: `Arch-Desktop`).
3. Em **Key type**, marque `Authentication Key`.
4. Cole a chave pública exata exibida pelo comando `cat ~/.ssh/id_ed25519.pub`.
5. Salve em **Add SSH key**.

### Testar a conexão com o GitHub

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

---

# 3. 🐚 Instalação e configuração do ZSH

## 3.1 Instalar ZSH

Instala ZSH e `zsh-completions`:

```bash
sudo pacman -S --needed zsh zsh-completions
```

Verifica a versão instalada:

```bash
zsh --version
```

Define o ZSH como shell padrão do usuário:

```bash
chsh -s "$(command -v zsh)"
```

> Faça logout e login novamente para aplicar a alteração do shell padrão.

## 3.2 Instalar Curl e Git

```bash
sudo pacman -S --needed curl git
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

Instala o Starship diretamente dos repositórios oficiais do Arch (`extra`):

```bash
sudo pacman -S --needed starship
```

Verifica a versão:

```bash
starship --version
```

## 3.7 Configurar o `~/.zshrc`

Edite o arquivo `~/.zshrc`:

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

No Arch Linux, você pode instalar as Nerd Fonts via Pacman ou manualmente.

### Opção via Pacman:

```bash
sudo pacman -S ttf-jetbrains-mono-nerd --noconfirm
```

### Opção manual:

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

Após instalar, configure o seu emulador de terminal para usar **`JetBrainsMono Nerd Font`** — evite selecionar a `JetBrains Mono` padrão, pois ela não possui os ícones Nerd Font e quebra símbolos do Starship.

Para aplicar direto via linha de comando no **Ptyxis** (GNOME):

```bash
gsettings set org.gnome.Ptyxis font-name 'JetBrainsMono Nerd Font 10'
```

## 3.9 ⭐ Configurar o Starship

Cria a pasta de configuração:

```bash
mkdir -p ~/.config
```

Cria e edita o arquivo de configuração do Starship:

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

Este guia fornece todo o ecossistema necessário para uma instalação moderna, limpa e produtiva no **Arch Linux**. Aproveite a flexibilidade do Pacman e do AUR para gerenciar seu ambiente de desenvolvimento.

> 💡 **Dica:** Sempre consulte a página principal da [ArchWiki](https://wiki.archlinux.org/) para detalhes avançados de hardware ou personalização do sistema.

---

# 4. 🎨 Guia Completo — GRUB + Tema Vimix (Arch Linux)

> **Ambiente de Referência:** Arch Linux / EndeavourOS / Manjaro e derivados.

> [!WARNING]
> **Aviso Importante & Gestão de Risco:**
> Esta seção de customização do GRUB e instalação do tema Vimix **não é estritamente necessária** para o funcionamento do sistema operacional ou para a configuração do ambiente de desenvolvimento. Trata-se de uma alteração estética e de organização avançada do bootloader.
> 
> **Riscos envolvidos:**
> - **Incapacidade de Inicialização (*Boot Loop* / Tela Preta):** Editar scripts em `/etc/grub.d/` (como o `10_linux`) ou alterar parâmetros como `GRUB_GFXMODE` pode impedir o carregamento do menu gráfico ou do próprio kernel.
> - **Perda de Opções de Recuperação (*Recovery Mode* / Fallback):** A remoção de submenus de kernels adicionais e entradas *fallback* elimina as vias padrão de contingência do sistema caso ocorra uma falha após atualização de drivers ou de versão do kernel (*rolling release*).
> - **Acesso Restrito ao Firmware:** Desabilitar a entrada `30_uefi-firmware` remove o atalho para as configurações de BIOS/UEFI diretamente pelo menu do GRUB.
> - **Remoção Incorreta de Kernels:** Apagar pacotes de kernel ativos via Pacman sem verificar a versão em uso (`uname -r`) pode deixar o sistema sem imagem de boot.
> 
> 💡 **Recomendação:** Crie o backup recomendado (Passo 1), execute todas as verificações antes do *reboot* e tenha um pendrive de boot (*Live USB*) à mão para eventuais recuperações via `arch-chroot`.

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

Faz backup do `/boot/grub/grub.cfg`:

```bash
sudo cp -a /boot/grub/grub.cfg ~/backup-grub/grub.cfg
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
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

### 4. Verificar se o Windows está sendo detectado

```bash
sudo grep -i "windows" /boot/grub/grub.cfg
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
sudo pacman -S --noconfirm imagemagick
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

> ⚠️ **Raiz `/` criptografada (LUKS/LVM) com `/boot` separado:** o GRUB não lê `/usr/share/grub/themes` antes de descriptografar `/`. Use a flag `-b` para instalar diretamente em `/boot/grub/themes/vimix`:

```bash
sudo ./install.sh -b -t vimix -i color -s 1080p
```

### 12. Confirmar a configuração criada pelo tema

```bash
grep -E '^(GRUB_DEFAULT|GRUB_TIMEOUT_STYLE|GRUB_TIMEOUT|GRUB_THEME|GRUB_GFXMODE|GRUB_CMDLINE_LINUX_DEFAULT|GRUB_CMDLINE_LINUX)=' /etc/default/grub
```

### 13. Verificar os arquivos do Tema Vimix
> Caso tenha usado `-b`, verifique `/boot/grub/themes/vimix`.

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
> Use apenas se não utilizar `GRUB_DISABLE_SUBMENU=y` acima.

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

### 18. Verificar e limpar kernels antigos (Pacman)

Verificar o kernel atual:

```bash
uname -r
```

Verificar os kernels instalados:

```bash
pacman -Q | grep -E 'linux'
```

Remover kernels antigos ou não utilizados:

```bash
sudo pacman -Rns linux-lts # (exemplo, se aplicável)
```

Limpar pacotes órfãos desnecessários:

```bash
pacman -Qtdq | sudo pacman -Rns --noconfirm -
```

Confirmar imagens no `/boot`:

```bash
ls -lah /boot | grep -E 'vmlinuz|initramfs'
```

### 19. Gerar a configuração final e validar entradas (Arch)

```bash
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

Verificar as entradas do menu:

```bash
sudo grep -E "^(menuentry|submenu)" /boot/grub/grub.cfg
```

Confirmar remoção de submenus e fallback:

```bash
sudo grep -F "fallback" /boot/grub/grub.cfg
```

Confirmar ativação do Tema Vimix (`/usr/share/grub/themes/vimix` ou `/boot/grub/themes/vimix`):

```bash
grep -E '^GRUB_THEME=' /etc/default/grub
```

### 20. Reiniciar o sistema
> ⚠️ **Executar somente depois de todas as verificações acima.**

```bash
sudo reboot
```

