# 🦎 GuiaLinuxOpenSUSE

> Guia pessoal de comandos e configurações para **openSUSE** (Tumbleweed *rolling-release* e Leap estável).
>
> ⚠️ **Atenção:** o openSUSE utiliza o gerenciador de pacotes **Zypper** e o sistema de controle **YaST**. Leia cada seção antes de executar comandos com `sudo`.

---

# 1. 💻 Comandos úteis do terminal openSUSE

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
| `tree` | Mostra a estrutura de diretórios em árvore. |

## 1.2 📁 Copiar, mover e renomear

| Comando | Função |
|---|---|
| `mv antigo novo` | Renomeia arquivo ou pasta. |
| `mv arquivo destino/` | Move arquivo ou pasta para outro diretório. |
| `cp arquivo destino/` | Copia um arquivo para outro diretório. |
| `cp -r pasta destino/` | Copia uma pasta recursivamente. |

## 1.3 🗑️ Excluir arquivos e pastas

| Comando | Função |
|---|---|
| `rm arquivo.txt` | Remove um arquivo. |
| `rm -r pasta` | Remove uma pasta e seu conteúdo. |
| `rm -rf pasta` | Força a remoção de arquivos e diretórios sem confirmação. |
| `rmdir pasta` | Remove uma pasta vazia. |

## 1.4 📄 Visualização e edição

| Comando | Função |
|---|---|
| `cat arquivo.txt` | Exibe o conteúdo de um arquivo. |
| `nano arquivo.txt` | Abre um arquivo no editor Nano. |
| `code .` | Abre o diretório atual no Visual Studio Code. |

## 1.5 🔧 Permissões e proprietário

| Comando | Função |
|---|---|
| `chmod +x arquivo.sh` | Torna o arquivo executável. |
| `sudo chown $USER:$USER arquivo` | Altera proprietário para o usuário atual. |

## 1.6 🖥️ Terminal e sessão

| Comando / atalho | Função |
|---|---|
| `clear` | Limpa a tela do terminal. |
| `Ctrl + L` | Atalho para limpar a tela. |
| `exit` | Encerra a sessão do terminal. |
| `history` | Mostra histórico de comandos. |
| `source ~/.zshrc` | Recarrega as configurações do ZSH. |
| `exec zsh` | Reinicia a sessão do ZSH do zero (ideal após alterar plugins/`PATH`). |

## 1.7 📦 Gerenciamento de pacotes com Zypper

No openSUSE, o gerenciador principal de linha de comando é o **`zypper`**:

Atualiza os índices dos repositórios:

```bash
sudo zypper refresh
```

Atualização do sistema para openSUSE Tumbleweed (Rolling Release):

```bash
sudo zypper dup -y
```

Atualização de pacotes para openSUSE Leap:

```bash
sudo zypper update -y
```

Instala um pacote:

```bash
sudo zypper install -y nome-do-pacote
```

Remove um pacote e suas dependências não utilizadas:

```bash
sudo zypper remove -u nome-do-pacote
```

Procura um pacote nos repositórios:

```bash
zypper search nome-do-pacote
```

Exibe informações detalhadas de um pacote:

```bash
zypper info nome-do-pacote
```

Limpa o cache local de pacotes:

```bash
sudo zypper clean --all
```

---

# 2. 📦 Instalação de aplicativos e ferramentas

## 2.1 🧰 Dependências básicas

Atualiza os índices dos repositórios:

```bash
sudo zypper refresh
```

Instala utilitários de compilação, terminal e monitoramento (incluindo `btop` no lugar do obsoleto `gtop`):

```bash
sudo zypper install -y \
    curl \
    wget \
    git \
    ca-certificates \
    gpg2 \
    tar \
    unzip \
    gcc \
    gcc-c++ \
    make \
    python3 \
    tree \
    fastfetch \
    htop \
    btop \
    fzf \
    gparted
```

## 2.2 🟢 Node.js e npm

Instala Node.js e npm:

```bash
sudo zypper install -y nodejs npm
```

Verifica a versão do Node.js:

```bash
node -v
```

Verifica a versão do npm:

```bash
npm -v
```

> Nota: Para monitoramento de sistema no terminal, utilize `btop` ou `htop` instalados na seção 2.1 (o pacote `gtop` foi descontinuado).

## 2.3 🚀 Antigravity CLI (agy)

O **Antigravity CLI** (`agy`) é o assistente inteligente avançado de terminal e desenvolvimento.

Instala o Antigravity CLI via HTTPS seguro:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://antigravity.google/cli/install.sh | bash
```

Garante `~/.local/bin` no `PATH` do Zsh:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
```

Recarrega a configuração do Zsh:

```bash
source ~/.zshrc
```

Valida a instalação:

```bash
agy --version
```

## 2.4 🧑‍💻 Visual Studio Code

Importa a chave GPG oficial da Microsoft:

```bash
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
```

Adiciona o repositório oficial do VS Code no Zypper:

```bash
sudo zypper addrepo https://packages.microsoft.com/yumrepos/vscode vscode
```

Atualiza os índices de repositórios:

```bash
sudo zypper refresh
```

Instala o Visual Studio Code:

```bash
sudo zypper install -y code
```

Verifica a versão instalada:

```bash
code --version
```

## 2.5 🐳 Docker Engine e Docker Compose

Instala o Docker Engine e o Docker Compose v2:

```bash
sudo zypper install -y docker docker-compose docker-compose-switch
```

Habilita e inicia o daemon do Docker:

```bash
sudo systemctl enable --now docker
```

Adiciona seu usuário ao grupo `docker`:

```bash
sudo usermod -aG docker "$USER"
```

Verifica a versão do Docker:

```bash
docker --version
```

Verifica a versão do Docker Compose:

```bash
docker compose version
```

> Reinicie a sessão ou execute `newgrp docker` para validar as permissões.

## 2.6 🧲 qBittorrent

Instala o qBittorrent oficial dos repositórios openSUSE:

```bash
sudo zypper install -y qbittorrent
```

Verifica a versão instalada:

```bash
qbittorrent --version
```

## 2.7 📦 Flatpak & Flathub

Instala o suporte a Flatpak:

```bash
sudo zypper install -y flatpak
```

Adiciona o repositório Flathub:

```bash
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
```

Exemplo — instala o Discord via Flathub:

```bash
flatpak install flathub com.discordapp.Discord -y
```

## 2.8 ☕ Java / OpenJDK

Instala o OpenJDK 21 LTS e ferramentas de desenvolvimento:

```bash
sudo zypper install -y java-21-openjdk java-21-openjdk-devel
```

Valida o runtime Java:

```bash
java --version
```

Valida o compilador `javac`:

```bash
javac --version
```

## 2.9 🔧 Git + SSH + GitHub

Gera uma chave SSH Ed25519:

```bash
ssh-keygen -t ed25519 -C "SEU_EMAIL_REAL"
```

Inicia o agente SSH na sessão atual:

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

---

# 3. 🐚 ZSH, Starship e Nerd Fonts

## 3.1 Instalar ZSH & Oh My Zsh

Instala ZSH:

```bash
sudo zypper install -y zsh
```

Define como shell padrão:

```bash
chsh -s "$(command -v zsh)"
```

Instala Oh My Zsh:

```bash
sh -c "$(curl --proto '=https' --tlsv1.2 -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
```

## 3.2 Zinit & Starship

Define a variável de diretório do Zinit:

```bash
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
```

Cria o diretório pai:

```bash
mkdir -p "$(dirname "$ZINIT_HOME")"
```

Clona o repositório oficial do Zinit:

```bash
git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
```

Instala o Starship Prompt:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://starship.rs/install.sh | sh -s -- -y
```

> Os dotfiles completos estão em `dotfiles/.zshrc` (incluindo *lazy-loading* para NVM, Conda e SDKMAN) e `dotfiles/starship.toml` na raiz deste repositório. Se instalar o Anaconda, basta rodar `~/anaconda3/bin/conda config --set auto_activate false` — não é necessário executar `conda init zsh`.

Reinicia a sessão do ZSH do zero para ativar todos os plugins (como `fzf-tab`) e configurações:

```bash
exec zsh
```

## 3.3 Nerd Fonts (JetBrains Mono)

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

Extrai o pacote de fontes:

```bash
unzip -o JetBrainsMono.zip
```

Remove o arquivo compactado temporário:

```bash
rm -f JetBrainsMono.zip
```

Atualiza o cache de fontes:

```bash
fc-cache -fv
```

Nas configurações do emulador de terminal, selecione **`JetBrainsMono Nerd Font`** — evite a `JetBrains Mono` padrão sem ícones Nerd Font, pois símbolos do Starship podem sumir ou ficar quebrados.

Se estiver usando **Ptyxis** (GNOME), você pode aplicar a fonte direto pelo terminal:

```bash
gsettings set org.gnome.Ptyxis font-name 'JetBrainsMono Nerd Font 10'
```

---

# 4. 🎨 Bootloader e Customização

O openSUSE utiliza o GRUB2 integrado com snapshots do **Btrfs** e **Snapper**. Caso deseje personalizar o tema ou as entradas do bootloader:

> 💡 **Dicas para `/etc/default/grub` e LUKS:**
> - Se a partição `/` for criptografada (LUKS) com `/boot` separado, instale temas (como o `grub2-themes` / Vimix) usando a flag `-b` para gravar em `/boot/grub2/themes/`.
> - Para ajustar o tempo de escolha e limpar o menu sem editar scripts em `/etc/grub.d/`, use diretivas nativas em `/etc/default/grub` (`GRUB_TIMEOUT_STYLE=menu`, `GRUB_TIMEOUT=30`, `GRUB_DISABLE_OS_PROBER=false`, `GRUB_DISABLE_SUBMENU=y`, `GRUB_DISABLE_RECOVERY="true"`).

Atualiza a configuração do GRUB usando a ferramenta nativa do openSUSE:

```bash
sudo update-bootloader --refresh
```

Ou, alternativamente, gera o `grub.cfg` diretamente:

```bash
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```
