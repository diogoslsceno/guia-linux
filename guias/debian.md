# 🐧 GuiaLinuxDebian

> Guia pessoal de comandos e configurações para **Ubuntu, Debian e derivados** (Linux Mint, Pop!_OS, Zorin OS).
>
> ⚠️ **Atenção:** alguns comandos são específicos do Ubuntu/GNOME ou variam entre Debian 12/13 e Ubuntu 24.04/26.04. Leia cada seção antes de executar comandos com `sudo`, remoção de pacotes ou alteração de bootloader.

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
| `sudo chown "$USER:$USER" arquivo` | Altera o proprietário de um arquivo para o usuário e grupo atuais. |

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

## 1.7 📦 Gerenciamento de pacotes com APT

Atualiza o índice de pacotes disponíveis:

```bash
sudo apt update
```

Atualiza os pacotes instalados mantendo dependências atuais:

```bash
sudo apt upgrade -y
```

Atualiza o sistema resolvendo novas dependências ou substituições:

```bash
sudo apt full-upgrade -y
```

Remove dependências órfãs não mais necessárias:

```bash
sudo apt autoremove -y
```

Limpa arquivos `.deb` obsoletos do cache local do APT:

```bash
sudo apt autoclean
```

Instala um pacote específico:

```bash
sudo apt install -y nome-do-pacote
```

Remove um pacote instalado:

```bash
sudo apt remove -y nome-do-pacote
```

### 🔄 Reiniciar e desligar

Reinicia o computador imediatamente:

```bash
sudo reboot
```

Desliga o computador imediatamente:

```bash
sudo shutdown now
```

### 🖥️ Configurações do GNOME

Define a opacidade do perfil padrão do terminal **Ptyxis** (Ubuntu 25.10+/26.04) para 55%:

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

Verifica a configuração de áreas de trabalho dinâmicas:

```bash
gsettings get org.gnome.mutter dynamic-workspaces
```

Verifica a quantidade configurada de áreas de trabalho:

```bash
gsettings get org.gnome.desktop.wm.preferences num-workspaces
```

---

# 2. 📦 Instalação de aplicativos e ferramentas

## 2.1 🧰 Dependências básicas

Atualiza o índice do APT antes de instalar as dependências:

```bash
sudo apt update
```

Instala utilitários básicos de download, certificados e compilação:

```bash
sudo apt install -y curl wget git ca-certificates gnupg unzip build-essential
```

Opcional (apenas Ubuntu/Mint para suporte a PPAs — removido no Debian 13 Trixie):

```bash
sudo apt install -y software-properties-common
```

## 2.2 🖥️ Ferramentas do sistema

Exibe a estrutura de diretórios em formato de árvore:

```bash
sudo apt install -y tree
```

Exibe informações de sistema e hardware (disponível nativamente no Debian 13+ e Ubuntu 25.04+):

```bash
sudo apt install -y fastfetch
```

Monitor interativo moderno de recursos do sistema (substitui o legado `gtop`):

```bash
sudo apt install -y btop
```

Monitor clássico de processos no terminal:

```bash
sudo apt install -y htop
```

Buscador interativo *fuzzy* no terminal (necessário para ativar o plugin `fzf-tab` no ZSH):

```bash
sudo apt install -y fzf
```

Gerenciador gráfico de partições e discos:

```bash
sudo apt install -y gparted
```

Personalização avançada do GNOME:

```bash
sudo apt install -y gnome-tweaks
```

Gerenciador nativo de extensões do GNOME (substitui o antigo `chrome-gnome-shell`):

```bash
sudo apt install -y gnome-shell-extension-manager
```

Ferramenta de backup/snapshots do sistema:

```bash
sudo apt install -y timeshift
```

Efeito visual inspirado em Matrix no terminal:

```bash
sudo apt install -y cmatrix
```

Visualizador de espectro de áudio no terminal:

```bash
sudo apt install -y cava
```

> 💡 Nota: `neofetch` e `gtop` foram descontinuados; prefira `fastfetch` e `btop`.

## 2.3 🟢 Node.js e npm

### Opção 1: Via repositórios oficiais da distribuição

Instala Node.js e npm pelos pacotes padrão do APT:

```bash
sudo apt install -y nodejs npm
```

Verifica a versão do Node.js:

```bash
node -v
```

Verifica a versão do npm:

```bash
npm -v
```

### Opção 2: Via NodeSource (Versão Active LTS Recomendada)

> ⚠️ **Atenção:** revise scripts remotos antes de executar com `sudo -E`.

Configura o repositório oficial do NodeSource para a versão LTS atual:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
```

Instala o pacote `nodejs` (inclui `npm`):

```bash
sudo apt install -y nodejs
```

Verifica a versão do Node.js:

```bash
node -v
```

Verifica a versão do npm:

```bash
npm -v
```

## 2.4 🚀 Antigravity CLI (`agy`) e Gemini CLI

> 💡 **Pré-requisito:** se ainda não instalou o ZSH (Seção 3), aplique a linha de `PATH` no `~/.bashrc` ou após configurar o `~/.zshrc`.

Instala o Antigravity CLI (`agy`):

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://antigravity.google/cli/install.sh | bash
```

Adiciona `~/.local/bin` ao `PATH` no `~/.zshrc`:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
```

Recarrega as configurações do ZSH:

```bash
source ~/.zshrc
```

Verifica a instalação do Antigravity CLI:

```bash
agy --version
```

Opcional — instala o Gemini CLI globalmente via `npm` (configure prefixo de usuário para evitar `sudo npm`):

```bash
npm install -g @google/gemini-cli
```

Verifica a instalação do Gemini CLI:

```bash
gemini --version
```

## 2.5 🧑‍💻 Visual Studio Code

### Opção 1: Via Repositório Oficial Microsoft APT (DEB822 `.sources`)

Instala dependências de repositório:

```bash
sudo apt install -y wget gpg
```

Garante o diretório de chaveiros do APT:

```bash
sudo install -m 0755 -d /etc/apt/keyrings
```

Baixa e converte a chave GPG oficial da Microsoft:

```bash
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor | sudo tee /etc/apt/keyrings/packages.microsoft.gpg > /dev/null
```

Ajusta permissão de leitura na chave GPG:

```bash
sudo chmod a+r /etc/apt/keyrings/packages.microsoft.gpg
```

Cria o arquivo de repositório moderno no formato DEB822 (`/etc/apt/sources.list.d/vscode.sources`):

```bash
sudo tee /etc/apt/sources.list.d/vscode.sources > /dev/null <<'EOF'
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64 arm64 armhf
Signed-By: /etc/apt/keyrings/packages.microsoft.gpg
EOF
```

Atualiza a lista de pacotes:

```bash
sudo apt update
```

Instala o Visual Studio Code:

```bash
sudo apt install -y code
```

Verifica a instalação:

```bash
code --version
```

### Opção 2: Pacote `.deb` avulso oficial

Entra na pasta `~/Downloads`:

```bash
cd ~/Downloads
```

Baixa a versão estável para Debian/Ubuntu (`amd64`):

```bash
wget -O code.deb "https://code.visualstudio.com/sha/download?build=stable&os=linux-deb-x64"
```

Instala o pacote `.deb` baixado:

```bash
sudo apt install -y ./code.deb
```

Verifica a instalação:

```bash
code --version
```

### Opção 3: Snap (Ubuntu e derivados com Snapd)

Instala o VS Code via Snap:

```bash
sudo snap install --classic code
```

## 2.6 🔀 Meld e Sublime Merge

Instala o comparador visual de arquivos Meld:

```bash
sudo apt install -y meld
```

Instala o Sublime Merge via Snap (apenas sistemas com Snapd):

```bash
sudo snap install sublime-merge --classic
```

## 2.7 🐳 Docker e Docker Compose

### Para Ubuntu

Remove pacotes antigos ou conflitantes, caso existam:

```bash
dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc 2>/dev/null | cut -f1 | xargs -r sudo apt remove -y
```

Atualiza os índices do APT:

```bash
sudo apt update
```

Instala dependências para repositório HTTPS:

```bash
sudo apt install -y ca-certificates curl gnupg
```

Cria o diretório `/etc/apt/keyrings`:

```bash
sudo install -m 0755 -d /etc/apt/keyrings
```

Baixa a chave GPG oficial do Docker (Ubuntu):

```bash
sudo curl --proto '=https' --tlsv1.2 -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
```

Ajusta permissão de leitura da chave:

```bash
sudo chmod a+r /etc/apt/keyrings/docker.asc
```

Adiciona o repositório oficial do Docker para Ubuntu:

```bash
sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
```

Atualiza o índice do APT com o novo repositório:

```bash
sudo apt update
```

Instala Docker Engine, CLI, containerd, Buildx e Compose:

```bash
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

Habilita e inicia o serviço do Docker:

```bash
sudo systemctl enable --now docker
```

Verifica a versão do Docker:

```bash
docker --version
```

Verifica a versão do plugin Docker Compose v2:

```bash
docker compose version
```

Adiciona o usuário atual ao grupo `docker`:

```bash
sudo usermod -aG docker "$USER"
```

### Para Debian puro

Cria o diretório `/etc/apt/keyrings`:

```bash
sudo install -m 0755 -d /etc/apt/keyrings
```

Baixa a chave GPG oficial do Docker (Debian):

```bash
sudo curl --proto '=https' --tlsv1.2 -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
```

Ajusta permissão de leitura da chave:

```bash
sudo chmod a+r /etc/apt/keyrings/docker.asc
```

Adiciona o repositório oficial do Docker para Debian:

```bash
sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
```

Atualiza o índice do APT:

```bash
sudo apt update
```

Instala Docker Engine e Docker Compose v2:

```bash
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

Habilita e inicia o serviço do Docker:

```bash
sudo systemctl enable --now docker
```

Adiciona o usuário atual ao grupo `docker`:

```bash
sudo usermod -aG docker "$USER"
```

> 💡 Após adicionar o usuário ao grupo `docker`, reinicie a sessão ou execute `newgrp docker` para usar sem `sudo`.

## 2.8 💬 Discord

Entra na pasta `~/Downloads`:

```bash
cd ~/Downloads
```

Baixa o pacote `.deb` oficial mais recente do Discord:

```bash
wget -O discord.deb 'https://discord.com/api/download?platform=linux&format=deb'
```

Confere o tamanho do pacote baixado:

```bash
ls -lh discord.deb
```

Instala o pacote `.deb`:

```bash
sudo apt install -y ./discord.deb
```

Verifica o caminho do executável instalado:

```bash
command -v discord
```

## 2.9 ☕ Java / OpenJDK

Atualiza os índices do APT:

```bash
sudo apt update
```

Instala o OpenJDK 21 LTS (disponível no Ubuntu 24.04+ e Debian 13+):

```bash
sudo apt install -y openjdk-21-jdk openjdk-21-jre
```

Opcional — instala o OpenJDK 25 (quando disponível no repositório da versão):

```bash
sudo apt install -y openjdk-25-jdk
```

Verifica a versão do runtime Java:

```bash
java --version
```

Verifica a versão do compilador `javac`:

```bash
javac --version
```

Alterna a versão padrão do `java`:

```bash
sudo update-alternatives --config java
```

Alterna a versão padrão do `javac`:

```bash
sudo update-alternatives --config javac
```

Localiza o binário ativo do `java`:

```bash
command -v java
```

Localiza o binário ativo do `javac`:

```bash
command -v javac
```

Exibe o caminho real completo do executável Java:

```bash
readlink -f "$(command -v java)"
```

## 2.10 🐍 Anaconda

Atualiza os pacotes antes da instalação:

```bash
sudo apt update
```

Instala dependências gráficas e de rede necessárias ao instalador:

```bash
sudo apt install -y curl wget bzip2 ca-certificates
```

Entra na pasta `~/Downloads`:

```bash
cd ~/Downloads
```

Baixa o instalador do Anaconda (confira a versão e o hash SHA-256 em `repo.anaconda.com/archive/`):

```bash
wget -O Anaconda3-latest.sh https://repo.anaconda.com/archive/Anaconda3-2026.07-1-Linux-x86_64.sh
```

Exibe o hash SHA-256 do instalador baixado para conferência:

```bash
sha256sum Anaconda3-latest.sh
```

Executa o instalador interativo:

```bash
bash Anaconda3-latest.sh
```

> 💡 **Performance com ZSH:** se você usa o [`dotfiles/.zshrc`](../dotfiles/.zshrc) deste repositório (que já traz *lazy-loading* automático para o Conda), **não execute `conda init zsh`** — ele adiciona um hook síncrono que desacelera a abertura do terminal. Use `conda init zsh` apenas se não utilizar o `.zshrc` do repositório.

Inicializa o Conda no ZSH (apenas se não usar o *lazy-loading* do `dotfiles/.zshrc`):

```bash
~/anaconda3/bin/conda init zsh
```

Recarrega as configurações do ZSH:

```bash
source ~/.zshrc
```

Desativa a ativação automática do ambiente `base` (no Conda 26.5+, `auto_activate` substitui o alias legado `auto_activate_base`):

```bash
~/anaconda3/bin/conda config --set auto_activate false
```

Remove a configuração do Conda adicionada ao Bash, se desejar usar apenas no ZSH:

```bash
~/anaconda3/bin/conda init --reverse bash
```

Desativa o ambiente `base` na sessão atual:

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

Instala o gerenciador Flatpak:

```bash
sudo apt install -y flatpak
```

Integra o Flatpak à loja gráfica GNOME Software:

```bash
sudo apt install -y gnome-software-plugin-flatpak
```

Adiciona o repositório oficial Flathub:

```bash
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
```

Lista os repositórios Flatpak configurados:

```bash
flatpak remotes
```

### Apps Flatpak recomendados

> 💡 A JetBrains unificou as edições Community/Ultimate no IntelliJ IDEA e PyCharm a partir da linha 2025.3; caso algum ID antigo esteja arquivado no Flathub, utilize o JetBrains Toolbox (Seção 2.12).

Instala o IntelliJ IDEA Community:

```bash
flatpak install -y flathub com.jetbrains.IntelliJ-IDEA-Community
```

Instala o PyCharm Community:

```bash
flatpak install -y flathub com.jetbrains.PyCharm-Community
```

Instala o CLion:

```bash
flatpak install -y flathub com.jetbrains.CLion
```

Instala o PhpStorm:

```bash
flatpak install -y flathub com.jetbrains.PhpStorm
```

Instala o Android Studio:

```bash
flatpak install -y flathub com.google.AndroidStudio
```

Instala o Visual Studio Code:

```bash
flatpak install -y flathub com.visualstudio.code
```

### Permissões para IDEs via Flatpak

> ⚠️ **Aviso de Segurança:** `--filesystem=host` e `--device=all` reduzem significativamente o isolamento (sandbox) do Flatpak. Aplique apenas se a IDE precisar acessar SDKs/ferramentas do sistema host.

Libera acesso ao sistema de arquivos host para o VS Code:

```bash
flatpak override --user --filesystem=host com.visualstudio.code
```

Libera acesso a dispositivos para o VS Code:

```bash
flatpak override --user --device=all com.visualstudio.code
```

Libera acesso ao sistema de arquivos host para o Android Studio:

```bash
flatpak override --user --filesystem=host com.google.AndroidStudio
```

Libera acesso a dispositivos (ADB/emulador) para o Android Studio:

```bash
flatpak override --user --device=all com.google.AndroidStudio
```

Libera acesso ao sistema de arquivos host para o IntelliJ IDEA:

```bash
flatpak override --user --filesystem=host com.jetbrains.IntelliJ-IDEA-Community
```

Libera acesso ao sistema de arquivos host para o PyCharm:

```bash
flatpak override --user --filesystem=host com.jetbrains.PyCharm-Community
```

Libera acesso ao sistema de arquivos host para o CLion:

```bash
flatpak override --user --filesystem=host com.jetbrains.CLion
```

Libera acesso ao sistema de arquivos host para o PhpStorm:

```bash
flatpak override --user --filesystem=host com.jetbrains.PhpStorm
```

### Comandos úteis do Flatpak

Lista os aplicativos Flatpak instalados:

```bash
flatpak list
```

Atualiza todos os aplicativos Flatpak:

```bash
flatpak update -y
```

Remove um aplicativo Flatpak pelo ID:

```bash
flatpak uninstall com.jetbrains.IntelliJ-IDEA-Community
```

## 2.12 🧰 JetBrains Toolbox

> O JetBrains Toolbox é a forma recomendada de instalar e gerenciar IDEs JetBrains com atualizações automáticas. Em Ubuntu 24.04+ / Debian 13+, caso falte suporte FUSE para AppImages, instale `libfuse2t64` (`libfuse2` em versões anteriores).

Instala dependência de execução FUSE (Ubuntu 24.04+ / Debian 13+):

```bash
sudo apt install -y libfuse2t64
```

Entra na pasta `~/Downloads`:

```bash
cd ~/Downloads
```

Baixa o pacote oficial Linux do JetBrains Toolbox (via redirecionador oficial da JetBrains):

```bash
wget -O jetbrains-toolbox.tar.gz "https://data.services.jetbrains.com/products/download?platform=linux&code=TBA"
```

Extrai o arquivo baixado:

```bash
tar -xzf jetbrains-toolbox.tar.gz
```

Executa o instalador gráfico do JetBrains Toolbox:

```bash
./jetbrains-toolbox-*/bin/jetbrains-toolbox
```

## 2.13 📱 Android Studio

> 💡 Confira a versão mais recente em `developer.android.com/studio` antes de baixar (substitua `<VERSAO>`, ex.: `2025.1.1.14`, na URL abaixo).

Entra na pasta `~/Downloads`:

```bash
cd ~/Downloads
```

Baixa o tarball oficial do Android Studio:

```bash
wget -O android-studio.tar.gz "https://redirector.gvt1.com/edgedl/android/studio/ide-zips/<VERSAO>/android-studio-<VERSAO>-linux.tar.gz"
```

Cria o diretório de instalação em `/opt/android-studio`:

```bash
sudo mkdir -p /opt/android-studio
```

Extrai o Android Studio para `/opt/android-studio`:

```bash
sudo tar -xzf android-studio.tar.gz -C /opt/android-studio --strip-components=1
```

Cria um link simbólico global no `PATH`:

```bash
sudo ln -sf /opt/android-studio/bin/studio /usr/local/bin/android-studio
```

Abre o Android Studio:

```bash
android-studio
```

Na primeira inicialização, certifique-se de marcar e instalar:
- Android SDK
- Android SDK Command-line Tools
- Android Emulator
- Android SDK Platform Tools

## 2.14 🎥 OBS Studio

Atualiza a lista de pacotes:

```bash
sudo apt update
```

Instala o OBS Studio:

```bash
sudo apt install -y obs-studio
```

Verifica a versão instalada:

```bash
obs --version
```

Abre o OBS Studio:

```bash
obs
```

## 2.15 🧲 qBittorrent

### Opção 1: Via PPA oficial (Apenas Ubuntu e derivados)

Adiciona o PPA oficial estável do qBittorrent:

```bash
sudo add-apt-repository -y ppa:qbittorrent-team/qbittorrent-stable
```

Atualiza o índice do APT:

```bash
sudo apt update
```

Instala o qBittorrent:

```bash
sudo apt install -y qbittorrent
```

Verifica a versão instalada:

```bash
qbittorrent --version
```

### Opção 2: Via repositório oficial do sistema (Debian puro / APT padrão)

Atualiza o índice do APT:

```bash
sudo apt update
```

Instala o qBittorrent:

```bash
sudo apt install -y qbittorrent
```

Verifica a versão instalada:

```bash
qbittorrent --version
```

### Opção 3: Via Flatpak (Flathub)

Instala o qBittorrent pelo Flathub:

```bash
flatpak install -y flathub org.qbittorrent.qBittorrent
```

Executa via Flatpak:

```bash
flatpak run org.qbittorrent.qBittorrent
```

## 2.16 🛠️ Bootloader e Alternativa ao GRUB Customizer

> ⚠️ **Aviso:** O antigo `grub-customizer` foi removido dos repositórios padrão do Debian moderno/Ubuntu por gerar scripts proxy em `/etc/grub.d/` que conflitam com atualizações do GRUB e com edições manuais (Seção 4). Para ajustes de bootloader, edite `/etc/default/grub` diretamente e execute `sudo update-grub`.

## 2.17 🔧 Git + SSH + GitHub

### Criar/configurar uma chave SSH

Lista as chaves existentes na pasta `~/.ssh`:

```bash
ls -la ~/.ssh
```

Cria uma nova chave Ed25519 (substitua pelo e-mail da sua conta GitHub):

```bash
ssh-keygen -t ed25519 -C "SEU_EMAIL_REAL"
```

> ⚠️ Só remova chaves antigas manualmente se tiver certeza de que não são mais usadas em outros serviços.

Inicia o `ssh-agent` na sessão atual:

```bash
eval "$(ssh-agent -s)"
```

Adiciona a chave privada ao agente SSH:

```bash
ssh-add ~/.ssh/id_ed25519
```

Lista as chaves carregadas no agente:

```bash
ssh-add -l
```

Exibe a chave pública para copiar e colar no GitHub:

```bash
cat ~/.ssh/id_ed25519.pub
```

No GitHub:
1. Acesse **Settings → SSH and GPG keys → New SSH key**.
2. Em **Title**, informe um nome para identificar a máquina (ex: `Debian-Laptop`).
3. Em **Key type**, selecione `Authentication Key`.
4. Cole o conteúdo de `~/.ssh/id_ed25519.pub`.
5. Clique em **Add SSH key**.

### Testar a conexão

Testa a autenticação SSH com o GitHub:

```bash
ssh -T git@github.com
```

Resultado esperado:
```text
Hi SEU_USUARIO! You've successfully authenticated,
but GitHub does not provide shell access.
```

### Configurar identidade do Git

Define o nome global nos commits:

```bash
git config --global user.name "SEU NOME"
```

Define o e-mail global nos commits:

```bash
git config --global user.email "SEU_EMAIL_REAL"
```

Lista todas as configurações globais aplicadas:

```bash
git config --global --list
```

### Configurar um repositório para usar SSH

Entra na pasta do repositório local:

```bash
cd CAMINHO/DO/SEU/REPOSITORIO
```

Verifica a URL remota atual:

```bash
git remote -v
```

Altera o remoto `origin` de HTTPS para SSH:

```bash
git remote set-url origin git@github.com:USUARIO/REPOSITORIO.git
```

Confere o novo endereço remoto:

```bash
git remote -v
```

### Fluxo básico para enviar alterações

Verifica o estado dos arquivos no repositório:

```bash
git status
```

Adiciona as alterações ao stage:

```bash
git add .
```

Cria o commit com uma mensagem descritiva:

```bash
git commit -m "Atualiza projeto"
```

Envia os commits para o repositório remoto:

```bash
git push
```

---

# 3. 🐚 Instalação e configuração do ZSH

## 3.1 Instalar ZSH

Instala o pacote `zsh`:

```bash
sudo apt install -y zsh
```

Verifica a versão instalada:

```bash
zsh --version
```

Define o ZSH como shell padrão do usuário:

```bash
chsh -s "$(command -v zsh)"
```

> Após `chsh`, encerre a sessão do usuário e faça login novamente para ativar o ZSH como shell padrão.

## 3.2 Instalar Curl e Git

Atualiza e instala `curl` e `git`:

```bash
sudo apt install -y curl git
```

Verifica a versão do `curl`:

```bash
curl --version
```

Verifica a versão do `git`:

```bash
git --version
```

## 3.3 Instalar Oh My Zsh

Instala o Oh My Zsh em modo não-interativo:

```bash
sh -c "$(curl --proto '=https' --tlsv1.2 -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
```

Abre o arquivo `~/.zshrc` para inspeção:

```bash
nano ~/.zshrc
```

Recarrega as configurações do ZSH:

```bash
source ~/.zshrc
```

## 3.4 Instalar plugins (opcional sem Zinit)

> 💡 **Nota:** Esta etapa é **opcional** se você utilizar o **Zinit** (Seções 3.5 e 3.7). Evite ativar o mesmo plugin simultaneamente no Oh My Zsh e no Zinit.

Instala `zsh-syntax-highlighting` no Oh My Zsh:

```bash
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
```

Instala `zsh-autosuggestions` no Oh My Zsh:

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
```

## 3.5 Instalar Zinit

Clona o repositório oficial do Zinit:

```bash
git clone --depth=1 https://github.com/zdharma-continuum/zinit.git "${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
```

## 3.6 Instalar Starship

Instala o Starship Prompt:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://starship.rs/install.sh | sh -s -- -y
```

Verifica a versão do Starship:

```bash
starship --version
```

## 3.7 Configurar o `~/.zshrc`

Você pode copiar diretamente o arquivo otimizado [`dotfiles/.zshrc`](../dotfiles/.zshrc) deste repositório ou editar `~/.zshrc` manualmente:

```bash
nano ~/.zshrc
```

Conteúdo completo recomendado (alinhado com [`dotfiles/.zshrc`](../dotfiles/.zshrc)):

```zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""

COMPLETION_WAITING_DOTS="true"
DISABLE_UNTRACKED_FILES_DIRTY="true"
ZSH_DISABLE_COMPFIX="true"

plugins=(git sudo)
[[ -f "$ZSH/oh-my-zsh.sh" ]] && source "$ZSH/oh-my-zsh.sh"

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

if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi

export EDITOR="nano"
export NVM_DIR="$HOME/.nvm"
typeset -U path PATH
() {
    local dir
    for dir in /usr/local/go/bin "$HOME/.cargo/bin" "$HOME/bin" "$HOME/.local/bin"; do
        [[ -d "$dir" ]] && path=("$dir" $path)
    done
    if [[ -d "$NVM_DIR/versions/node" ]]; then
        local -a nvm_bins
        nvm_bins=("$NVM_DIR"/versions/node/*/bin(Nn))
        (( ${#nvm_bins} )) && path=("${nvm_bins[-1]}" $path)
    fi
}
export PATH

# Lazy-loading para NVM, Conda e SDKMAN (mantém abertura em < 0.1s)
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

alias cp="cp -i"
alias mv="mv -i"
alias rm="rm -I"
alias l="ls -la"
alias ll="ls -lh"
alias la="ls -A"
alias ..="cd .."
alias ...="cd ../.."
alias c="clear"
alias zshconfig="$EDITOR ~/.zshrc"
alias reload="source ~/.zshrc"
```

Salve no Nano (`Ctrl + O` → `Enter` → `Ctrl + X`) e recarregue:

```bash
source ~/.zshrc
```

Ou reinicie a sessão do ZSH do zero (recomendado após alterar plugins, `PATH` ou ao migrar do Bash):

```bash
exec zsh
```

## 3.8 🔤 Nerd Font — opcional

Cria a pasta de fontes do usuário:

```bash
mkdir -p ~/.local/share/fonts
```

Entra na pasta de fontes:

```bash
cd ~/.local/share/fonts
```

Baixa a JetBrains Mono Nerd Font:

```bash
wget -O JetBrainsMono.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
```

Extrai as fontes sobrescrevendo arquivos anteriores:

```bash
unzip -o JetBrainsMono.zip
```

Remove o arquivo `.zip` temporário após extrair:

```bash
rm -f JetBrainsMono.zip
```

Atualiza o cache de fontes do sistema:

```bash
fc-cache -fv
```

Nas configurações do terminal (ex: Ptyxis, GNOME Terminal, Tilix), selecione **`JetBrainsMono Nerd Font`** — evite selecionar a `JetBrains Mono` padrão do sistema, pois ela não inclui os ícones Nerd Font e faz símbolos do Starship sumirem ou ficarem quebrados.

Para aplicar direto via linha de comando no **Ptyxis** (Ubuntu 25.10+/26.04):

```bash
gsettings set org.gnome.Ptyxis font-name 'JetBrainsMono Nerd Font 10'
```

## 3.9 ⭐ Configurar o Starship

Cria a pasta de configuração:

```bash
mkdir -p ~/.config
```

Abre o arquivo de configuração do Starship:

```bash
nano ~/.config/starship.toml
```

### Tema original (alinhado com [`dotfiles/starship.toml`](../dotfiles/starship.toml))

```toml
command_timeout = 1000

format = """
[░▒▓](#a3aed2)\
[  ](bg:#a3aed2 fg:#090c0c)\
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
command_timeout = 1000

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

# 4. 🎨 Guia Completo — GRUB + Tema Vimix (Ubuntu / Debian)

> [!WARNING]
> **Aviso Importante & Gestão de Risco:**
> Esta seção de customização do GRUB e instalação do tema Vimix **é opcional** e envolve alterações avançadas do bootloader:
> - Editar `/etc/grub.d/10_linux` (que pode ser sobrescrito em atualizações de `grub-common`) ou alterar `GRUB_GFXMODE` pode causar falha de inicialização se mal configurado.
> - Remover o *Recovery Mode* ou desabilitar `30_uefi-firmware` reduz opções rápidas de contingência no boot.
> - Purgar pacotes de kernel sem confirmar a versão ativa (`uname -r`) pode deixar o sistema sem kernel inicializável.
>
> 💡 **Recomendação:** Crie o backup completo (Passo 1) e tenha um Live USB à mão antes de reiniciar.

---

### 1. Criar backup do GRUB

Cria a pasta de backup:

```bash
mkdir -p ~/backup-grub
```

Faz backup de `/etc/default/grub`:

```bash
sudo cp -a /etc/default/grub ~/backup-grub/grub
```

Faz backup de `/boot/grub/grub.cfg`:

```bash
sudo cp -a /boot/grub/grub.cfg ~/backup-grub/grub.cfg
```

Faz backup da pasta `/etc/grub.d`:

```bash
sudo cp -a /etc/grub.d ~/backup-grub/grub.d
```

### 2. Verificar o backup

Confirma os arquivos salvos no backup:

```bash
ls -lah ~/backup-grub
```

### 3. Atualizar o GRUB antes da instalação do tema

Regenera a configuração atual do GRUB:

```bash
sudo update-grub
```

### 4. Verificar se o Windows está sendo detectado

Verifica se há entrada do Windows no `grub.cfg`:

```bash
sudo grep -i "windows" /boot/grub/grub.cfg
```

### 5. Clonar e acessar o repositório do tema Vimix

Clona o repositório oficial `grub2-themes` em `~/Downloads`:

```bash
git clone --depth=1 https://github.com/vinceliuice/grub2-themes.git ~/Downloads/grub2-themes
```

Entra na pasta do tema:

```bash
cd ~/Downloads/grub2-themes
```

### 6. Verificar o repositório clonado

Confere o estado do repositório:

```bash
git status
```

Confere a origem remota:

```bash
git remote -v
```

### 7. Verificar as opções do instalador

Exibe os parâmetros aceitos pelo script do tema:

```bash
./install.sh --help
```

### 8. Instalar o ImageMagick

Atualiza o índice do APT:

```bash
sudo apt update
```

Instala o ImageMagick (usado para processar as imagens do tema):

```bash
sudo apt install -y imagemagick
```

### 9. Confirmar a instalação do ImageMagick

Verifica a versão (ImageMagick 6 usa `convert`; ImageMagick 7+ usa `magick`):

```bash
convert --version
```

### 10. Verificar a pasta de temas do GRUB

Lista os temas atualmente instalados:

```bash
ls -lah /usr/share/grub/themes
```

### 11. Instalar o Tema Vimix

Instala o tema `vimix` com ícones coloridos em resolução `1080p` (instalação padrão em `/usr/share/grub/themes/vimix`):

```bash
sudo ./install.sh -t vimix -i color -s 1080p
```

> ⚠️ **Raiz `/` criptografada (LUKS/LVM) com `/boot` separado:** o GRUB não consegue ler `/usr/share/grub/themes` antes de descriptografar `/`. Nesse caso, use a flag `-b` para instalar diretamente em `/boot/grub/themes/vimix`:

```bash
sudo ./install.sh -b -t vimix -i color -s 1080p
```

### 12. Confirmar a configuração aplicada pelo tema

Exibe os parâmetros relevantes no `/etc/default/grub`:

```bash
grep -E '^(GRUB_DEFAULT|GRUB_TIMEOUT_STYLE|GRUB_TIMEOUT|GRUB_THEME|GRUB_GFXMODE|GRUB_CMDLINE_LINUX_DEFAULT|GRUB_CMDLINE_LINUX)=' /etc/default/grub
```

### 13. Verificar os arquivos do Tema Vimix

Lista os arquivos instalados (ou `/boot/grub/themes/vimix` se usou `-b`):

```bash
ls -lah /usr/share/grub/themes/vimix
```

### 14. Limpar entradas e ajustar tempo de boot via `/etc/default/grub` (recomendado)

> 💡 **Método seguro (dispensa editar `/etc/grub.d/10_linux`):** usar as diretivas nativas em `/etc/default/grub` mantém o menu apenas com Linux e Windows (em dual boot), sobrevive a atualizações do GRUB e evita erros de sintaxe em scripts do sistema.

Abre `/etc/default/grub` no editor:

```bash
sudo vim /etc/default/grub
```

Linhas recomendadas para adicionar/manter em `/etc/default/grub`:

```env
GRUB_DEFAULT=0
GRUB_TIMEOUT_STYLE=menu
GRUB_TIMEOUT=30
GRUB_DISABLE_OS_PROBER=false
GRUB_DISABLE_SUBMENU=y
GRUB_DISABLE_RECOVERY="true"
GRUB_DISABLE_MEMTEST=true
```

Remove a permissão de execução de `30_uefi-firmware` (opcional — oculta "UEFI Firmware Settings"; reversível com `chmod +x`):

```bash
sudo chmod -x /etc/grub.d/30_uefi-firmware
```

Confirma que `30_uefi-firmware` está sem bit de execução (`-rw-r--r--`):

```bash
ls -l /etc/grub.d/30_uefi-firmware
```

### 15. Alternativa avançada: editar `/etc/grub.d/10_linux` (opcional — apenas se não usar `GRUB_DISABLE_SUBMENU=y`)

Cria cópia de segurança do script `10_linux`:

```bash
sudo cp -a /etc/grub.d/10_linux /etc/grub.d/10_linux.vimix-backup
```

Remove a permissão de execução do backup:

```bash
sudo chmod -x /etc/grub.d/10_linux.vimix-backup
```

Lista as permissões de `10_linux` e do backup:

```bash
ls -l /etc/grub.d/10_linux*
```

Abre `/etc/grub.d/10_linux` no editor:

```bash
sudo vim /etc/grub.d/10_linux
```

Substitua o bloco final de submenu/recovery do arquivo `/etc/grub.d/10_linux` por:

```sh
if [ "x$is_top_level" = xtrue ]; then
  linux_entry "${OS}" "${version}" simple \
              "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
  is_top_level=false
fi

done

echo "$title_correction_code"
```

Confirma as últimas 30 linhas de `/etc/grub.d/10_linux`:

```bash
tail -n 30 /etc/grub.d/10_linux
```

### 16. Verificar os parâmetros finais do GRUB

Exibe os parâmetros configurados em `/etc/default/grub`:

```bash
grep -E '^(GRUB_DEFAULT|GRUB_TIMEOUT_STYLE|GRUB_TIMEOUT|GRUB_DISABLE_OS_PROBER|GRUB_DISABLE_SUBMENU|GRUB_DISABLE_RECOVERY|GRUB_DISABLE_MEMTEST|GRUB_THEME|GRUB_GFXMODE|GRUB_CMDLINE_LINUX_DEFAULT|GRUB_CMDLINE_LINUX)=' /etc/default/grub
```

### 17. Verificar e limpar kernels antigos com segurança

Exibe a versão do kernel atualmente em execução (NUNCA remova esta versão):

```bash
uname -r
```

Lista todos os pacotes de kernel e headers instalados no sistema:

```bash
dpkg -l | grep -E 'linux-image|linux-headers'
```

Remove um kernel antigo específico que não esteja em uso (substitua `<VERSAO_ANTIGA>` pela versão antiga confirmada acima):

```bash
sudo apt purge -y "linux-image-<VERSAO_ANTIGA>*" "linux-headers-<VERSAO_ANTIGA>*"
```

Remove dependências de kernel não mais utilizadas:

```bash
sudo apt autoremove -y
```

Confirma os arquivos de kernel restantes em `/boot`:

```bash
ls -lah /boot | grep -E 'vmlinuz|initrd'
```

### 18. Gerar a configuração final e validar entradas

Regenera o arquivo `/boot/grub/grub.cfg`:

```bash
sudo update-grub
```

Lista as entradas principais e submenus gerados:

```bash
sudo grep -E "^(menuentry|submenu)" /boot/grub/grub.cfg
```

Confirma ausência de entradas de `recovery mode`:

```bash
sudo grep -F "recovery mode" /boot/grub/grub.cfg
```

Confirma presença da entrada do Windows (em dual boot):

```bash
sudo grep -i "Windows Boot Manager" /boot/grub/grub.cfg
```

Confirma ativação do Tema Vimix em `/etc/default/grub` (`/usr/share/grub/themes/vimix` ou `/boot/grub/themes/vimix`):

```bash
grep -E '^GRUB_THEME=' /etc/default/grub
```

Reinicia o sistema após validar todas as checagens acima:

```bash
sudo reboot
```
