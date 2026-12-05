# 🚀 guia-linux

Guias passo a passo organizados em **blocos de comando único**, dotfiles prontos e scripts modulares para configurar terminal (**ZSH + Zinit + Starship**), ferramentas de desenvolvimento e boot em múltiplos sistemas.

## 📚 Guias Disponíveis

| Ecossistema | Guia | Destaques |
|---|---|---|
| 🐧 **Debian / Ubuntu** | [`guias/debian.md`](./guias/debian.md) | APT, DEB822 (VS Code), Docker, SDKMAN, Node, Java, ZSH + Starship e GRUB Vimix |
| 🎩 **Fedora** | [`guias/fedora.md`](./guias/fedora.md) | DNF5, Flatpak/Flathub, Docker, VS Code RPM, `grubby` + aviso BLS e ZSH |
| 🏹 **Arch Linux** | [`guias/arch.md`](./guias/arch.md) | Pacman (`-Syu --needed`), Yay/AUR, Docker, `archlinux-java`, Starship oficial e GRUB |
| 🦎 **openSUSE** | [`guias/opensuse.md`](./guias/opensuse.md) | Zypper (Tumbleweed/Leap), Docker, VS Code, Java, Flatpak, ZSH e Snapper/GRUB |
| 📱 **Termux (Android)** | [`guias/termux.md`](./guias/termux.md) | `pkg`, `code-server`, SSH (porta 8022), `proot-distro` (glibc), `termux-api` e `extra-keys` |
| 🐧 **WSL 2** | [`guias/wsl.md`](./guias/wsl.md) | `.wslconfig`, `/etc/wsl.conf` (`systemd`), Ext4 vs `/mnt/c`, Docker e WSLg |
| 🪟 **Windows 10 & 11** | [`guias/windows.md`](./guias/windows.md) | WinGet, PowerShell 7 + `$PROFILE`, Starship, debloat e remoção segura de dual boot (EFI) |
| 📜 **Legado (Original)** | [`guias/legado/GuiaBaseDebian.txt`](./guias/legado/GuiaBaseDebian.txt) | Anotações brutas originais do projeto (sanitizadas para referência histórica) |

---

## ⚡ Instalação Rápida

Execute o orquestrador universal (detecta a distro automaticamente e aplica pacotes, ZSH, Zinit, Starship, JetBrains Mono e dotfiles):

```bash
git clone https://github.com/diogoslsceno/guia-linux.git && cd guia-linux && ./scripts/install.sh
```

Scripts individuais em [`scripts/`](./scripts/): `setup-debian.sh`, `setup-fedora.sh`, `setup-arch.sh` e `setup-termux.sh` (compartilham funções via [`scripts/lib/common.sh`](./scripts/lib/common.sh)).

---

## 📁 Estrutura do Repositório

```text
guia-linux/
├── dotfiles/          # .zshrc, starship.toml e termux.properties
├── guias/             # 7 guias dedicados (.md) + legado/GuiaBaseDebian.txt
├── scripts/           # install.sh, setup-*.sh e lib/common.sh
├── tests/             # validate_repo.py (sintaxe, segurança, PII e blocos únicos)
├── .github/workflows/ # CI com ShellCheck + bash -n + validate_repo.py
├── LICENSE
└── README.md
```

---

## 🛡️ Validação

```bash
python3 tests/validate_repo.py
```
