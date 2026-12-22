# 🪟 GuiaLinuxWSL2

> Guia pessoal de comandos, boas práticas e configurações para o **WSL 2 (Windows Subsystem for Linux)**.
>
> ⚠️ **Atenção:** O WSL 2 roda um kernel Linux real virtualizado via Hyper-V leve no Windows 10/11. Ele possui particularidades de rede, compartilhamento de sistema de arquivos (`/mnt/c`) e inicialização via `systemd`.
> Para configurar e otimizar seu ambiente nativo do Windows 10/11 (PowerShell, Winget, debloat e ferramentas), consulte também o [Guia Windows 10/11 (`guias/windows.md`)](./windows.md).

---

# 1. ⚙️ Comandos do WSL no Windows & Configurações

## 1.1 💻 Comandos Úteis do WSL (Executar no PowerShell do Windows)

Instala o WSL 2 com a distribuição padrão (Ubuntu):

```powershell
wsl --install
```

Atualiza o kernel e componentes do WSL para a versão mais recente:

```powershell
wsl --update
```

Exibe o status geral e a versão padrão do WSL:

```powershell
wsl --status
```

Exibe as versões detalhadas instaladas do kernel e WSL:

```powershell
wsl --version
```

Lista todas as distribuições instaladas e seus respectivos status/versão:

```powershell
wsl --list --verbose
```

Encerra todas as instâncias em execução do WSL (necessário após editar configurações):

```powershell
wsl --shutdown
```

## 1.2 🚀 Arquivo `.wslconfig` (Host Windows)

No Windows, crie ou edite o arquivo `%USERPROFILE%\.wslconfig` para limitar os recursos do Hyper-V e evitar consumo excessivo de memória:

```ini
[wsl2]
memory=8GB            # Limite máximo de memória RAM alocada para o WSL
processors=4          # Quantidade de núcleos de CPU
swap=4GB              # Tamanho do swap
localhostForwarding=true

[experimental]
autoMemoryReclaim=gradual  # Libera memória RAM de volta para o Windows gradualmente
sparseVhd=true             # Reduz automaticamente o tamanho do disco virtual (.vhdx)
```

## 1.3 🐧 Arquivo `/etc/wsl.conf` (Dentro do Linux)

No terminal do seu Linux no WSL, configure `/etc/wsl.conf`:

```ini
[boot]
systemd=true          # Habilita systemd (essencial para docker, cron e serviços)

[network]
generateResolvConf=true

[interop]
enabled=true
appendWindowsPath=false  # Evita poluir o PATH do Linux com executáveis do Windows
```

Aplique as mudanças reiniciando o WSL no PowerShell do Windows:

```powershell
wsl --shutdown
```

---

# 2. ⚡ Desempenho e Armazenamento

> [!IMPORTANT]
> **Regra de Ouro do WSL 2:**
> **Sempre** clone repositórios e execute projetos dentro do sistema de arquivos nativo do Linux (`/home/$USER/` ou `~`).
> Acessar arquivos através de `/mnt/c/` envolve ponte de rede/emulação de disco 9P, o que reduz drasticamente a velocidade de leitura e escrita do Git, Node.js e compiladores.

| Caminho | Desempenho | Uso Ideal |
|---|---|---|
| `~/projetos/` (`Linux Nativo`) | ⚡ Máxima Velocidade (Ext4) | Código-fonte, Docker, `node_modules`, builds |
| `/mnt/c/Users/...` (`Windows NTFS`) | 🐢 Lento (Ponte 9P) | Apenas transferência pontual de arquivos |

---

# 3. 📦 Ferramentas e Ambiente de Desenvolvimento no WSL

## 3.1 🧰 Dependências Base

Se estiver usando a distribuição padrão Ubuntu no WSL:

Atualiza os índices do APT:

```bash
sudo apt update
```

Instala as dependências básicas:

```bash
sudo apt install -y curl wget git zsh ca-certificates gnupg tree htop build-essential
```

Instala o `fastfetch` (disponível nativamente no Ubuntu 25.04+ e Debian 13+):

```bash
sudo apt install -y fastfetch
```

## 3.2 🧑‍💻 Visual Studio Code & Remote WSL

A melhor forma de usar o VS Code no WSL é instalando o VS Code no Windows e utilizando a extensão oficial **WSL** (Remote - WSL).

No terminal do WSL, abre a pasta atual diretamente no VS Code do Windows conectado ao Linux:

```bash
code .
```

## 3.3 🐳 Docker no WSL 2

Você tem duas abordagens principais:

### Opção 1: Docker Desktop para Windows (GUI)
1. Instale o Docker Desktop no Windows.
2. Em **Settings → Resources → WSL Integration**, ative sua distribuição.

### Opção 2: Docker Engine Nativo no WSL (Leve e sem interface gráfica)
Com o `systemd=true` ativado em `/etc/wsl.conf`, instale o Docker diretamente no Linux (consulte o [guias/debian.md](./debian.md#27--docker-e-docker-compose)).

## 3.4 🚀 Antigravity CLI (`agy`)

> ⚠️ **Atenção:** revise scripts remotos antes de executar em seu usuário.

Adiciona o repositório NodeSource LTS:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
```

Instala o Node.js:

```bash
sudo apt install -y nodejs
```

Instala o Antigravity CLI:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://antigravity.google/cli/install.sh | bash
```

Garante `~/.local/bin` no `PATH` do ZSH:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
```

Recarrega o arquivo de configuração do shell:

```bash
source ~/.zshrc
```

Verifica a instalação:

```bash
agy --version
```

## 3.5 🧲 qBittorrent no WSL

Para ambientes WSL 2 com interface gráfica (**WSLg** nativo no Windows 11), você pode executar o qBittorrent desktop normalmente:

Adiciona o PPA oficial do qBittorrent (Ubuntu):

```bash
sudo add-apt-repository ppa:qbittorrent-team/qbittorrent-stable -y
```

Atualiza a lista de pacotes:

```bash
sudo apt update
```

Instala o qBittorrent:

```bash
sudo apt install -y qbittorrent
```

Executa o qBittorrent como janela nativa no Windows via WSLg:

```bash
qbittorrent &
```

Caso esteja sem interface gráfica ou em servidor headless, utilize `qbittorrent-nox`:

Instala a versão headless (`qbittorrent-nox`):

```bash
sudo apt install -y qbittorrent-nox
```

Inicia o serviço web na porta `8080` (`http://localhost:8080`):

```bash
qbittorrent-nox
```

---

# 4. 🐚 ZSH, Starship e Windows Terminal

1. **Instale a fonte JetBrains Mono Nerd Font no Windows** para que os glifos apareçam corretamente no **Windows Terminal**.
2. No Windows Terminal, acesse **Configurações → Perfis → Sua Distro → Aparência → Tipo de Letra** e selecione **`JetBrainsMono Nerd Font`** *(evite selecionar a `JetBrains Mono` comum sem ícones Nerd Font, pois os símbolos do Starship ficarão quebrados)*.
3. Configure ZSH e Starship normalmente no WSL:

Instala o Oh My Zsh:

```bash
sh -c "$(curl --proto '=https' --tlsv1.2 -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
```

Instala o Starship Prompt:

```bash
curl --proto '=https' --tlsv1.2 -fsSL https://starship.rs/install.sh | sh -s -- -y
```

Ativa o Starship no `~/.zshrc`:

```bash
echo 'eval "$(starship init zsh)"' >> ~/.zshrc
```

Reinicia a sessão do ZSH do zero para aplicar as alterações:

```bash
exec zsh
```
