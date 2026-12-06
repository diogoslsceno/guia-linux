# 📱 GuiaLinuxTermux

> Guia pessoal de comandos e configurações para **Termux**, ambiente de terminal e ecossistema Linux no Android.
>
> ⚠️ **Atenção:** 
> - **Fonte de Instalação:** Instale o Termux e seus plugins exclusivamente via **F-Droid** ou **GitHub Releases**. A versão disponível na Google Play Store foi descontinuada e não recebe mais atualizações de repositórios.
> - **Arquitetura & libc:** O Termux roda nativamente sobre a biblioteca C do Android (**Bionic libc**) e sua árvore de arquivos fica confinada no prefixo `$PREFIX` (`/data/data/com.termux/files/usr`). Ele não possui o padrão FHS tradicional de distribuições desktop (não há `/bin`, `/lib` ou `/usr` na raiz do sistema sem PRoot/chroot).
> - **Otimização de Bateria:** Para evitar que o sistema Android encerre sessões e serviços em background, desative a otimização de bateria nas configurações do dispositivo para o Termux.

---

# 1. 💻 Comandos úteis do terminal Termux

## 1.1 📍 Navegação e diretórios

| Comando | Função |
|---|---|
| `pwd` | Mostra o caminho completo do diretório atual. |
| `ls` | Lista arquivos e pastas do diretório atual. |
| `ls -la` | Lista todos os arquivos, incluindo ocultos, com detalhes e permissões. |
| `cd nome-da-pasta` | Entra em uma pasta específica. |
| `cd ..` | Volta para o diretório anterior. |
| `cd ~` | Vai para o diretório home do Termux (`$HOME`). |
| `cd $PREFIX` | Acessa a raiz dos binários e configurações instaladas no Termux. |
| `mkdir nome-da-pasta` | Cria uma nova pasta. |
| `mkdir -p caminho/completo` | Cria múltiplas pastas encadeadas caso não existam. |
| `touch arquivo.txt` | Cria um arquivo vazio ou atualiza timestamp. |
| `tree` | Mostra a estrutura de diretórios em formato de árvore. Requer instalação. |

## 1.2 📁 Copiar, mover e renomear

| Comando | Função |
|---|---|
| `mv antigo novo` | Renomeia arquivo ou pasta. |
| `mv arquivo destino/` | Move arquivo ou pasta para outro diretório. |
| `cp arquivo destino/` | Copia um arquivo para outro diretório. |
| `cp -r pasta destino/` | Copia uma pasta e todo o seu conteúdo recursivamente. |

## 1.3 🗑️ Excluir arquivos e pastas

> ⚠️ Cuidado com `rm -rf`: a exclusão é imediata e irreversível.

| Comando | Função |
|---|---|
| `rm arquivo.txt` | Remove um arquivo. |
| `rm -r pasta` | Remove uma pasta e seu conteúdo. |
| `rm -rf pasta` | Força a remoção de uma pasta e todo o conteúdo sem confirmação. |
| `rmdir pasta` | Remove uma pasta vazia. |

## 1.4 📄 Visualização e edição

| Comando | Função |
|---|---|
| `cat arquivo.txt` | Exibe o conteúdo de um arquivo no terminal. |
| `less arquivo.txt` | Visualiza arquivos longos com paginação interativa. |
| `nano arquivo.txt` | Editor de texto amigável em terminal. |
| `micro arquivo.txt` | Editor de texto moderno de terminal com suporte a mouse e atalhos comuns. |
| `termux-open arquivo.pdf` | Abre o arquivo no aplicativo padrão correspondente do Android. |
| `termux-open --view url` | Abre uma URL no navegador padrão do Android. |

## 1.5 🔧 Permissões e particularidades de armazenamento

No Termux, o usuário padrão gerencia seu próprio diretório `$HOME` sem necessidade de `sudo`.

Adiciona permissão de execução a um script:

```bash
chmod +x script.sh
```

Permissão padrão para arquivos de texto/configuração (`rw-r--r--`):

```bash
chmod 644 arquivo.txt
```

Permissão padrão para diretórios (`rwxr-xr-x`):

```bash
chmod 755 pasta/
```

> 💡 **Nota sobre `/sdcard` e Armazenamento Compartilhado:**
> Os diretórios do cartão SD / armazenamento interno compartilhado do Android (`/sdcard` ou `~/storage/shared`) utilizam emulação FAT/fuse gerenciada pelo Android. Neles, permissões de execução POSIX (`chmod +x`) e links simbólicos podem não funcionar. Sempre clone seus repositórios e compile projetos dentro de `$HOME` (`~`).

## 1.6 📱 Atalhos de terminal e controle no Termux

O Termux possui combinações especiais utilizando os botões físicos de volume do smartphone para simular teclas ausentes no teclado touch:

| Combinação | Efeito |
|---|---|
| `Volume Down + C` | Envia sinal `Ctrl + C` (interrompe o processo atual). |
| `Volume Down + D` | Envia sinal `Ctrl + D` (EOF / fecha sessão). |
| `Volume Down + Z` | Envia sinal `Ctrl + Z` (suspende processo para background). |
| `Volume Down + L` | Envia `Ctrl + L` (limpa a tela do terminal). |
| `Volume Down + A` | Move o cursor para o início da linha (`Ctrl + A`). |
| `Volume Down + E` | Move o cursor para o fim da linha (`Ctrl + E`). |
| `Volume Up + Q` | Mostra ou oculta a barra de teclas extras virtuais. |
| `Volume Up + W` | Move o cursor para cima (`Up Arrow`). |
| `Volume Up + S` | Move o cursor para baixo (`Down Arrow`). |
| `Volume Up + A` | Move o cursor para a esquerda (`Left Arrow`). |
| `Volume Up + D` | Move o cursor para a direita (`Right Arrow`). |
| `Volume Up + T` | Simula a tecla `Tab` (autocompletar). |

### 🛠️ Comandos de controle da sessão

Limpa o buffer da tela:

```bash
clear
```

Mostra o histórico de comandos digitados:

```bash
history
```

Recarrega as configurações do ZSH:

```bash
source ~/.zshrc
```

Reinicia a sessão do ZSH do zero (ideal após alterar plugins ou `PATH`):

```bash
exec zsh
```

Recarrega configurações visuais e propriedades do Termux:

```bash
termux-reload-settings
```

Encerra a sessão do terminal:

```bash
exit
```

## 1.7 📦 Gerenciamento de pacotes com PKG

No Termux, o utilitário recomendado é o **`pkg`**, que funciona como um invólucro (*wrapper*) otimizado sobre o `apt` (escolhendo mirrors ativos automaticamente).

Atualiza os índices de repositórios:

```bash
pkg update
```

Atualiza todos os pacotes instalados:

```bash
pkg upgrade -y
```

Instala um pacote:

```bash
pkg install nome-do-pacote -y
```

Remove um pacote:

```bash
pkg uninstall nome-do-pacote
```

Remove dependências órfãs (via `apt`):

```bash
apt autoremove -y
```

Procura um pacote nos repositórios:

```bash
pkg search nome-do-pacote
```

Exibe informações detalhadas de um pacote:

```bash
pkg show nome-do-pacote
```

Lista todos os pacotes instalados:

```bash
pkg list-installed
```

Limpa o cache de pacotes baixados:

```bash
pkg clean
```

### 🌐 Alterar espelho de repositório (Mirror Selector)

Caso sinta lentidão nos downloads ou erros de conexão com os repositórios oficiais:

```bash
# Abre menu interativo para escolher o mirror mais rápido
termux-change-repo
```

### 🗃️ Habilitar repositórios complementares

O ecossistema Termux disponibiliza repositórios adicionais mantidos pela comunidade:

Repositório com ferramentas de ambiente gráfico X11:

```bash
pkg install x11-repo -y
```

Repositório de utilitários para dispositivos com root:

```bash
pkg install root-repo -y
```

Termux User Repository (TUR — pacotes comunitários extras):

```bash
pkg install tur-repo -y
```

## 1.8 📂 Acesso ao armazenamento do dispositivo (Android Storage)

Para permitir que o Termux acesse as pastas compartilhadas do celular (Downloads, Documentos, Fotos, etc.):

```bash
# Solicita permissão de armazenamento ao Android
termux-setup-storage
```

Após conceder a permissão no pop-up do Android, o diretório `~/storage` será criado com atalhos simbólicos:
- `~/storage/shared`: Raiz do armazenamento interno.
- `~/storage/downloads`: Pasta Downloads do celular.
- `~/storage/dcim`: Fotos e câmera.
- `~/storage/pictures`: Imagens do sistema.
- `~/storage/music`: Músicas.
- `~/storage/external-1`: Cartão MicroSD externo (se houver).

---

# 2. 📦 Instalação de aplicativos e ferramentas

## 2.1 🧰 Dependências básicas

Pacotes fundamentais para downloads, certificados, manipulação de arquivos e compilações:

Atualiza os índices dos repositórios do Termux:

```bash
pkg update
```

Instala os pacotes base necessários para downloads, certificados, compactação e compilação:

```bash
pkg install -y \
    curl \
    wget \
    git \
    ca-certificates \
    gnupg \
    tar \
    unzip \
    zip \
    jq \
    build-essential \
    clang \
    make
```

## 2.2 🖥️ Ferramentas CLI do sistema

Estrutura de diretórios em árvore:

```bash
pkg install tree -y
```

Informações detalhadas do sistema e hardware:

```bash
pkg install fastfetch -y
```

Monitor interativo de processos:

```bash
pkg install htop -y
```

Monitor interativo moderno de recursos via terminal (substituto recomendado para o antigo `gtop`):

```bash
pkg install btop -y
```

Buscador interativo *fuzzy* no terminal (necessário para ativar o plugin `fzf-tab` no ZSH):

```bash
pkg install fzf -y
```

Multiplexador de terminal (essencial para dividir tela e manter sessões ativas):

```bash
pkg install tmux -y
```

Analisador interativo de uso de disco:

```bash
pkg install ncdu -y
```

Editor moderno de terminal:

```bash
pkg install micro -y
```

Efeito Matrix no terminal:

```bash
pkg install cmatrix -y
```

Ferramentas nativas do Termux:

```bash
pkg install termux-tools -y
```

## 2.3 🟢 Node.js e npm

Instala o Node.js versão LTS (recomendada; ou troque `nodejs-lts` por `nodejs` para a versão Current):

```bash
pkg install nodejs-lts -y
```

Verifica a versão do Node.js:

```bash
node -v
```

Verifica a versão do npm:

```bash
npm -v
```

> 💡 **Nota de Configuração de Binários Globais do NPM:**
> No Termux, pacotes globais do npm são instalados diretamente no `$PREFIX/bin`, ficando imediatamente disponíveis no terminal sem necessidade de `sudo`.

## 2.4 🚀 Antigravity CLI (agy)

O **Antigravity CLI** (`agy`) é o assistente inteligente avançado de terminal e desenvolvimento.

> [!NOTE]
> **Compatibilidade Bionic libc no Android:** O Termux utiliza a biblioteca C do Android (**Bionic**) em vez da **glibc** padrão de distribuições Linux desktop. Caso o binário nativo do instalador exija glibc no seu dispositivo ARM/Android, execute-o dentro de uma distribuição Debian/Ubuntu configurada via **`proot-distro`** (Seção 2.9).

Instala o Antigravity CLI via HTTPS seguro:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://antigravity.google/cli/install.sh | bash
```

Garante a inclusão dos diretórios locais no `PATH`:

```bash
echo 'export PATH="$HOME/.local/bin:$PREFIX/bin:$PATH"' >> ~/.zshrc
```

Recarrega as configurações do Zsh:

```bash
source ~/.zshrc
```

Verifica a instalação da ferramenta:

```bash
agy --version
```

## 2.5 🧑‍💻 Visual Studio Code no Termux (`code-server`)

Como o VS Code tradicional é um aplicativo desktop (Electron), a forma mais estável e produtiva de programar com VS Code nativamente no celular ou tablet é utilizando o **`code-server`** (VS Code rodando em backend no Termux e acessado via navegador web).

### Opção 1: Instalação via TUR (Termux User Repository) — Recomendado

Ativa o repositório TUR:

```bash
pkg install tur-repo -y
```

Instala o `code-server` compilado nativamente para Termux:

```bash
pkg install code-server -y
```

### Opção 2: Instalação via npm

Instala dependências de compilação nativas:

```bash
pkg install python make clang nodejs-lts -y
```

Instala o `code-server` globalmente (sem flag `--unsafe-perm`, removida nas versões modernas do npm):

```bash
npm install -g code-server
```

### Executar e acessar o VS Code

> [!WARNING]
> **Segurança ao executar o `code-server`:** Evite usar `--auth none` se o seu dispositivo estiver conectado em redes compartilhadas ou se alterar `--bind-addr` para `0.0.0.0`. Para acesso apenas local, mantenha sempre `127.0.0.1:8080` ou utilize a senha padrão gerada em `~/.config/code-server/config.yaml`.

Inicia o `code-server` restrito ao endereço local (`127.0.0.1:8080`) com a autenticação padrão habilitada:

```bash
code-server --bind-addr 127.0.0.1:8080
```

Abra o navegador do Android (Chrome, Firefox, Brave) e acesse:
```text
http://localhost:8080
```

> 💡 **Dica de Produtividade:** No navegador do Android, toque no menu de 3 pontos e escolha **"Adicionar à tela inicial"** para transformar o VS Code em um Web App (PWA) em tela cheia com suporte a teclado físico e mouse.

## 2.6 🔧 Git + SSH + GitHub

### Criar e configurar chave SSH no dispositivo

Cria o diretório `~/.ssh` caso ainda não exista:

```bash
mkdir -p ~/.ssh
```

Aplica a permissão restrita obrigatória na pasta `.ssh`:

```bash
chmod 700 ~/.ssh
```

Lista chaves já existentes para não sobrescrever uma chave em uso:

```bash
ls -la ~/.ssh
```

Gera uma nova chave Ed25519 (substitua pelo seu e-mail do GitHub):

```bash
ssh-keygen -t ed25519 -C "SEU_EMAIL_REAL"
```

Inicia o SSH Agent:

```bash
eval "$(ssh-agent -s)"
```

Adiciona a chave privada ao agente:

```bash
ssh-add ~/.ssh/id_ed25519
```

Exibe a chave pública para copiar no GitHub:

```bash
cat ~/.ssh/id_ed25519.pub
```

### Adicionar chave no GitHub:
1. Acesse **GitHub → Settings → SSH and GPG keys → New SSH key**.
2. No campo **Title**, identifique o aparelho (ex: `Galaxy-Termux` ou `Xiaomi-Termux`).
3. Em **Key type**, selecione `Authentication Key`.
4. Cole o conteúdo exibido pelo comando `cat ~/.ssh/id_ed25519.pub`.
5. Clique em **Add SSH key**.

### Testar a conexão:

```bash
ssh -T git@github.com
```

Resultado esperado:
```text
Hi SEU_USUARIO! You've successfully authenticated,
but GitHub does not provide shell access.
```

### Configurar identidade do Git:

Define o nome global do autor de commits:

```bash
git config --global user.name "SEU NOME"
```

Define o e-mail global do Git:

```bash
git config --global user.email "SEU_EMAIL_REAL"
```

Define `main` como branch padrão ao iniciar novos repositórios:

```bash
git config --global init.defaultBranch main
```

Verifica a configuração aplicada:

```bash
git config --global --list
```

### Fluxo de trabalho com repositórios:

Clona um projeto via SSH:

```bash
git clone git@github.com:USUARIO/REPOSITORIO.git
```

Acessa o diretório clonado:

```bash
cd REPOSITORIO
```

Verifica os arquivos modificados:

```bash
git status
```

Adiciona as alterações ao stage:

```bash
git add .
```

Registra o commit local:

```bash
git commit -m "feat: implementa nova funcionalidade via Termux"
```

Envia os commits para o repositório remoto:

```bash
git push
```

## 2.7 🐍 Python & Ambientes Virtuais

Instala Python 3 e pip:

```bash
pkg install python python-pip -y
```

Instala bibliotecas C necessárias para compilação de wheels científicos:

```bash
pkg install libxml2 libxslt libffi -y
```

Verifica a versão do Python:

```bash
python --version
```

Verifica a versão do pip:

```bash
pip --version
```

Cria um ambiente virtual isolado:

```bash
python -m venv ~/meu-env
```

Ativa o ambiente virtual:

```bash
source ~/meu-env/bin/activate
```

Desativa o ambiente virtual:

```bash
deactivate
```

## 2.8 ☕ Java / OpenJDK & Outras Linguagens

Instala o OpenJDK 21 LTS no Termux (ou `openjdk-17` caso prefira):

```bash
pkg install openjdk-21 -y
```

Verifica a versão do Java:

```bash
java -version
```

Verifica a versão do compilador `javac`:

```bash
javac -version
```

Instala o compilador Rust e Cargo:

```bash
pkg install rust -y
```

Verifica a versão do compilador Rust:

```bash
rustc --version
```

Verifica a versão do Cargo:

```bash
cargo --version
```

Instala o compilador Go:

```bash
pkg install golang -y
```

Verifica a versão do Go:

```bash
go version
```

## 2.9 🐧 PRoot Distro (Linux Completo sem Root)

O `proot-distro` é uma ferramenta oficial que permite executar sistemas operacionais Linux completos (como Debian, Ubuntu, Arch Linux, Alpine, Fedora) isolados dentro do Termux sem necessidade de desbloqueio de bootloader ou root.

Instala o `proot-distro`:

```bash
pkg install proot-distro -y
```

Lista as distribuições disponíveis para instalação:

```bash
proot-distro list
```

Instala o Debian (ou substitua por `ubuntu`, `archlinux`, etc.):

```bash
proot-distro install debian
```

Entra na distribuição instalada:

```bash
proot-distro login debian
```

Dentro da distribuição PRoot, você tem um ambiente Linux com padrão FHS (`/usr`, `/etc`, `/bin`), permitindo rodar `apt`, compilar pacotes glibc padrão e isolar dependências complexas. Para sair de volta ao Termux, basta digitar `exit`.

## 2.10 📱 Termux:API (Integração com Hardware Android)

O pacote `termux-api` permite controlar o hardware do smartphone por meio de scripts e comandos no terminal (requer a instalação do app companheiro **Termux:API** via F-Droid).

```bash
pkg install termux-api -y
```

### Exemplos práticos de uso da API:

Mostra o status detalhado da bateria (formato JSON):

```bash
termux-battery-status
```

Lê o conteúdo da área de transferência do Android:

```bash
termux-clipboard-get
```

Copia um texto para a área de transferência:

```bash
termux-clipboard-set "Texto copiado direto do terminal!"
```

Emite uma notificação nativa no Android:

```bash
termux-notification --title "Termux Alerta" --content "Script finalizado com sucesso!"
```

Exibe uma mensagem flutuante (Toast):

```bash
termux-toast "Compilação concluída!"
```

Vibra o smartphone por 500 milissegundos:

```bash
termux-vibrate -d 500
```

Liga a lanterna do celular:

```bash
termux-torch on
```

Desliga a lanterna do celular:

```bash
termux-torch off
```

Informações da conexão Wi-Fi atual:

```bash
termux-wifi-connectioninfo
```

---

# 3. 🐚 Instalação e configuração do ZSH

## 3.1 Instalar ZSH

Instala o interpretador ZSH:

```bash
pkg install zsh -y
```

Verifica a versão instalada:

```bash
zsh --version
```

Define o ZSH como shell padrão do Termux:

```bash
chsh -s zsh
```

## 3.2 Instalar Curl e Git

Instala o Curl e o Git:

```bash
pkg install curl git -y
```

Verifica a versão do Curl:

```bash
curl --version
```

Verifica a versão do Git:

```bash
git --version
```

## 3.3 Instalar Oh My Zsh

Instala o Oh My Zsh sem intervenção interativa imediata:

```bash
sh -c "$(curl --proto '=https' --tlsv1.2 -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
```

Abre o arquivo de configuração para edição:

```bash
nano ~/.zshrc
```

Recarrega as configurações:

```bash
source ~/.zshrc
```

## 3.4 Instalar plugins do ZSH

> 💡 **Nota:** Esta etapa é **opcional** se você utilizar o **Zinit** (Seções 3.5 e 3.7). Evite ativar o mesmo plugin simultaneamente no Oh My Zsh e no Zinit.

Destaque de sintaxe (`zsh-syntax-highlighting`):

```bash
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
```

Sugestões automáticas baseadas no histórico (`zsh-autosuggestions`):

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
```

## 3.5 Instalar Zinit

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

## 3.6 Instalar Starship Prompt

No Termux, o Starship pode ser instalado diretamente via pacote oficial do repositório:

Instalação nativa via `pkg`:

```bash
pkg install starship -y
```

Verifica a instalação:

```bash
starship --version
```

## 3.7 Configurar o `~/.zshrc`

Edite seu arquivo `~/.zshrc`:

```bash
nano ~/.zshrc
```

Adicione ao final do arquivo:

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

### Variáveis e Caminhos do Termux

typeset -U path PATH
export PATH="$HOME/.local/bin:$PREFIX/bin:$PATH"
export EDITOR="nano"
```

Salve no Nano: `Ctrl + O` (ou `Volume Down + O`) → `Enter` → `Ctrl + X` (ou `Volume Down + X`).

Recarregue as configurações:

```bash
source ~/.zshrc
```

Ou reinicie a sessão do ZSH do zero (recomendado após alterar plugins ou ao migrar do Bash):

```bash
exec zsh
```

## 3.8 🔤 Nerd Font e Estética no Termux

No Termux, as fontes personalizadas e paletas de cores devem ser salvas no diretório `~/.termux/`. O arquivo de fonte deve obrigatoriamente se chamar `font.ttf`.

Cria o diretório de configurações do Termux:

```bash
mkdir -p ~/.termux
```

Entra no diretório:

```bash
cd ~/.termux
```

Instala ferramentas de download e descompactação:

```bash
pkg install curl unzip -y
```

Baixa a release mais recente da JetBrains Mono Nerd Font via HTTPS seguro:

```bash
curl --proto '=https' --tlsv1.2 -fLo jb.zip "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip"
```

Extrai exclusivamente o arquivo regular da fonte:

```bash
unzip -oq jb.zip "JetBrainsMonoNerdFont-Regular.ttf"
```

Renomeia o arquivo extraído para `font.ttf`:

```bash
mv -f "JetBrainsMonoNerdFont-Regular.ttf" font.ttf
```

Remove o arquivo compactado temporário:

```bash
rm -f jb.zip
```

Aplica as novas fontes e configurações na tela instantaneamente:

```bash
termux-reload-settings
```

## 3.9 ⭐ Configurar o Starship

Cria a pasta de configuração:

```bash
mkdir -p ~/.config
```

Cria e abre o arquivo de configuração:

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

# 4. ⚙️ Customização avançada do Termux e Acesso Remoto

Como o Termux opera sobre o kernel do Android, não há inicializador GRUB a ser modificado. No ecossistema móvel, o controle de baixo nível e a alta produtividade concentram-se na personalização da **Barra de Teclas Extras**, na **Prevenção de Suspensão de Processos** e no **Servidor OpenSSH** (que possibilita controlar e programar no celular diretamente pelo teclado e tela do computador).

## 4.1 ⌨️ Configurar a Barra de Teclas Extras (`extra-keys`)

Crie uma barra de botões virtuais acima do teclado touch para agilizar a navegação com teclas essenciais (`ESC`, `TAB`, `CTRL`, `ALT`, aspas, barras e setas):

Garante a existência do diretório `~/.termux`:

```bash
mkdir -p ~/.termux
```

Abre o arquivo de propriedades para edição:

```bash
nano ~/.termux/termux.properties
```

Cole a seguinte configuração (arquivo também disponível em `dotfiles/termux.properties` neste repositório):

```properties
# Configuração de Teclas Extras Virtuais e Preferências do Termux
bell-character = ignore
fullscreen = false
use-black-ui = true

extra-keys = [ \
  ['ESC', 'TAB', 'CTRL', 'ALT', {key: '-', popup: '_'}, {key: '/', popup: '\\'}, 'HOME', 'UP', 'END'], \
  ['QUOTE', 'APOSTROPHE', 'TILDE', 'PIPE', {key: '(', popup: ')'}, {key: '[', popup: ']'}, 'LEFT', 'DOWN', 'RIGHT'] \
]
```

Aplique as mudanças imediatamente:

```bash
termux-reload-settings
```

## 4.2 🌐 Servidor OpenSSH (Acessar o Termux pelo Computador via Wi-Fi)

Configurar o SSH no Termux permite abrir um terminal do celular na tela do seu computador desktop ou laptop, aproveitando a rede local Wi-Fi.

### 1. Instalar o OpenSSH

```bash
pkg install openssh -y
```

### 2. Definir uma senha para o usuário do Termux

```bash
passwd
```
Digite e confirme uma senha segura.

### 3. Verificar o usuário e o IP local do celular

Mostra o nome de usuário do Termux:

```bash
whoami
```

Mostra o endereço IP local do smartphone (ou utilize `termux-wifi-connectioninfo` com a API):

```bash
ip -4 addr show wlan0
```

> O IP será algo no formato `192.168.1.X` ou `192.168.0.X`.

### 4. Iniciar o servidor SSH

No Termux, o OpenSSH escuta por padrão na porta **8022** (e não na 22, para não exigir privilégios de root):

```bash
sshd
```

### 5. Conectar a partir do Computador (Linux, macOS ou Windows PowerShell)

No terminal do seu computador:

```bash
ssh SEU_USUARIO@IP_DO_CELULAR -p 8022
```
*Exemplo:* `ssh u0_a245@192.168.1.15 -p 8022`

### 6. Parar o servidor SSH

```bash
pkill sshd
```

### (Opcional) Acesso seguro sem senha usando chave SSH pública do PC

No seu computador, copie sua chave pública para o Termux:

```bash
ssh-copy-id -p 8022 SEU_USUARIO@IP_DO_CELULAR
```

> 🔒 **Segurança das Chaves no Termux:**
> Certifique-se de que as permissões do diretório `.ssh` estejam restritas a você:
> ```bash
> chmod 700 ~/.ssh
> ```
> E restrinja também o arquivo `authorized_keys`:
> ```bash
> chmod 600 ~/.ssh/authorized_keys
> ```

## 4.3 🔋 Gestão de Energia e Prevenção de Encerramento (Wake-lock & Phantom Processes)

Por padrão, o Android suspende processos de aplicativos em segundo plano para economizar bateria quando a tela é desligada.

### 1. Prevenir suspensão via terminal (Wake-lock)

Impede o Android de suspender o Termux enquanto a tela estiver desligada:

```bash
termux-wake-lock
```

Libera o bloqueio quando terminar:

```bash
termux-wake-unlock
```

> 💡 **Recomendação de Bateria:** Acesse as **Configurações do Android → Aplicativos → Termux → Bateria** e marque como **"Sem Restrições"** (Unrestricted).

### 2. Desativar o "Phantom Process Killer" (Android 12, 13, 14+)

A partir do Android 12, o sistema operacional introduziu um monitor que encerra automaticamente qualquer aplicativo que gere mais de 32 processos filhos (provocando o erro `[Process completed (signal 9) - press Enter]` ao rodar `node`, `code-server`, `proot` ou compilações).

Para desativar essa limitação via computador com **ADB (Android Debug Bridge)** conectado via USB com depuração ativada:

Desabilita a sincronização de device_config nos testes (executar no terminal do PC):

```bash
adb shell "/system/bin/device_config set_sync_disabled_for_tests persistent"
```

Amplia o limite máximo de processos filhos do Activity Manager (executar no terminal do PC):

```bash
adb shell "/system/bin/device_config put activity_manager max_phantom_processes 2147483647"
```

*(No Android 14+, essa opção também pode ser desativada diretamente em **Configurações → Opções do Desenvolvedor → Desativar monitoramento de processos filhos** em algumas fabricantes).*

## 4.4 🚀 Inicialização automática de serviços com Termux:Boot

Com o aplicativo **Termux:Boot** (F-Droid), é possível iniciar servidores automaticamente ao ligar o celular:

Cria o diretório de inicialização do Termux:Boot:

```bash
mkdir -p ~/.termux/boot
```

Cria o script de inicialização automática:

```bash
cat << 'EOF' > ~/.termux/boot/start-services.sh
#!/data/data/com.termux/files/usr/bin/sh
termux-wake-lock
sshd
EOF
```

Concede permissão de execução ao script criado:

```bash
chmod +x ~/.termux/boot/start-services.sh
```

---

## 📌 Observações finais

O Termux transforma qualquer dispositivo Android em uma estação de desenvolvimento portátil e autossuficiente. A combinação de **ZSH + Starship**, **code-server**, **OpenSSH** e **proot-distro** oferece um ambiente Linux completo, conectado ao hardware do smartphone e pronto para produtividade em qualquer lugar.
