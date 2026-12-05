#!/usr/bin/env python3
"""Validador automatizado de segurança, sintaxe e blocos de comando único do guia-linux."""

from __future__ import annotations

import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
GUIDES_DIR = ROOT / "guias"
SCRIPTS_DIR = ROOT / "scripts"
LEGACY_FILE = GUIDES_DIR / "legado" / "GuiaBaseDebian.txt"

PII_PATTERNS = [
    (re.compile(r"\bdiogo\b", re.IGNORECASE), "nome pessoal 'diogo'"),
    (re.compile(r"slsceno", re.IGNORECASE), "identificador 'slsceno'"),
    (re.compile(r"/home/diogo\b", re.IGNORECASE), "caminho pessoal '/home/diogo'"),
    (re.compile(r"~/Documentos/codes", re.IGNORECASE), "caminho pessoal '~/Documentos/codes'"),
    (re.compile(r"introducao-machine-learning", re.IGNORECASE), "repositório pessoal legado"),
]

DEPRECATED_PATTERNS = [
    (re.compile(r"\bnpm\s+install\s+-g\s+gtop\b"), "pacote obsoleto 'gtop'"),
    (re.compile(r"RomanSetik\.JetBrainsMonoNerdFont"), "ID winget inválido 'RomanSetik'"),
    (re.compile(r"GnuWin32\.Tree"), "ID winget obsoleto 'GnuWin32.Tree'"),
    (re.compile(r"rm\s+-f\s+~/\.ssh/id_ed25519"), "remoção destrutiva de chave SSH"),
    (re.compile(r"--unsafe-perm"), "flag '--unsafe-perm' removida no npm moderno"),
    (re.compile(r"-SkipPublisherCheck"), "flag insegura '-SkipPublisherCheck'"),
    (re.compile(r"\bapt-transport-https\b"), "pacote obsoleto 'apt-transport-https'"),
    (re.compile(r"\bchrome-gnome-shell\b"), "pacote antigo 'chrome-gnome-shell' (use gnome-browser-connector)"),
    (re.compile(r"https?://\S*\*"), "URL com curinga '*' não funcional"),
    (re.compile(r"^\s*apt-key\b", re.MULTILINE), "comando obsoleto 'apt-key'"),
    (re.compile(r"(apt|dnf|yay)\s+install[^\n]*\bgrub-customizer\b"), "instalação de 'grub-customizer' desencorajada"),
]

SCRIPT_SECURITY_PATTERNS = [
    (re.compile(r"/tmp/JetBrainsMono"), "caminho previsível em /tmp (CWE-377)"),
]

EXEC_LANGS = {"bash", "powershell", "pwsh", "cmd"}


def count_commands_in_block(lines: list[str]) -> int:
    """Conta comandos executáveis em um bloco de terminal (ignorando comentários, linhas vazias, continuações `\\` e heredocs)."""
    cmd_count = 0
    in_continuation = False
    heredoc_delim: str | None = None

    for raw in lines:
        stripped = raw.strip()

        if heredoc_delim is not None:
            if stripped == heredoc_delim:
                heredoc_delim = None
            continue

        if in_continuation:
            in_continuation = stripped.endswith("\\")
            continue

        if not stripped or stripped.startswith("#"):
            continue

        cmd_count += 1

        # Detecta heredoc (ex: <<EOF ou <<'EOF' ou << 'EOF')
        m = re.search(r"<<-?\s*['\"]?([A-Za-z_][A-Za-z0-9_]*)['\"]?", stripped)
        if m:
            heredoc_delim = m.group(1)
            continue

        in_continuation = stripped.endswith("\\")

    return cmd_count


def validate_scripts(errors: list[str]) -> int:
    sh_files = sorted(SCRIPTS_DIR.rglob("*.sh"))
    for sh in sh_files:
        res = subprocess.run(["bash", "-n", str(sh)], capture_output=True, text=True)
        if res.returncode != 0:
            errors.append(f"[bash -n] {sh.relative_to(ROOT)}: {res.stderr.strip()}")

        if sh.parent == SCRIPTS_DIR and not (sh.stat().st_mode & 0o111):
            errors.append(f"[chmod +x] {sh.relative_to(ROOT)} não possui permissão de execução")

        text = sh.read_text(encoding="utf-8")
        for pat, desc in SCRIPT_SECURITY_PATTERNS:
            if pat.search(text):
                errors.append(f"[segurança] {sh.relative_to(ROOT)}: {desc}")
    return len(sh_files)


def check_pii(text: str) -> list[str]:
    """Verifica presença de dados pessoais (ignorando a URL oficial do próprio repositório)."""
    sanitized_public = re.sub(r"https?://github\.com/diogoslsceno/guia-linux(?:\.git)?", "", text)
    return [desc for pat, desc in PII_PATTERNS if pat.search(sanitized_public)]


def validate_legacy(errors: list[str]) -> None:
    if not LEGACY_FILE.exists():
        errors.append("[legado] guias/legado/GuiaBaseDebian.txt não encontrado")
        return
    text = LEGACY_FILE.read_text(encoding="utf-8")
    if "[LEGADO]" not in text[:500]:
        errors.append("[legado] guias/legado/GuiaBaseDebian.txt sem cabeçalho de documento legado")
    for desc in check_pii(text):
        errors.append(f"[PII legado] guias/legado/GuiaBaseDebian.txt contém {desc}")


def validate_guides(errors: list[str]) -> tuple[int, int]:
    guide_files = sorted(GUIDES_DIR.glob("*.md"))
    total_exec_blocks = 0

    for guide in guide_files:
        text = guide.read_text(encoding="utf-8")
        rel = guide.relative_to(ROOT)

        for desc in check_pii(text):
            errors.append(f"[PII] {rel}: contém {desc}")

        lines = text.splitlines()
        in_fence = False
        fence_lang = ""
        fence_start = 0
        fence_lines: list[str] = []

        for idx, raw in enumerate(lines, 1):
            stripped = raw.lstrip("> ").strip()
            if stripped.startswith("```"):
                if not in_fence:
                    in_fence = True
                    fence_lang = stripped[3:].strip().lower()
                    fence_start = idx
                    fence_lines = []
                else:
                    in_fence = False
                    block_text = "\n".join(fence_lines)
                    for pat, desc in DEPRECATED_PATTERNS:
                        if pat.search(block_text):
                            errors.append(f"[obsoleto/inseguro] {rel}:L{fence_start}-{idx}: {desc}")

                    if fence_lang in EXEC_LANGS:
                        # Ignora explicitamente apenas o conteúdo do arquivo $PROFILE
                        prev_context = "\n".join(lines[max(0, fence_start - 5):fence_start - 1])
                        is_config_file = "Conteúdo do arquivo `$PROFILE`" in prev_context
                        if not is_config_file:
                            total_exec_blocks += 1
                            cmds = count_commands_in_block(fence_lines)
                            if cmds > 1:
                                errors.append(
                                    f"[multi-comando] {rel}:L{fence_start}-{idx} ({fence_lang}) possui {cmds} comandos no mesmo bloco"
                                )
                            # Verifica TLS mínimo em comandos curl com URL externa
                            if re.search(r"\bcurl\b[^\n]*https?://", block_text) and "http://localhost" not in block_text and "--proto '=https'" not in block_text:
                                errors.append(
                                    f"[curl-tls] {rel}:L{fence_start}-{idx} usa curl sem \"--proto '=https' --tlsv1.2\""
                                )
            elif in_fence:
                fence_lines.append(raw.lstrip("> "))

    return len(guide_files), total_exec_blocks


def main() -> int:
    errors: list[str] = []
    n_scripts = validate_scripts(errors)
    validate_legacy(errors)
    n_guides, n_exec_blocks = validate_guides(errors)

    # Verifica PII nos dotfiles e README também
    for extra in [ROOT / "README.md", *(ROOT / "dotfiles").glob("*")]:
        if extra.is_file():
            text = extra.read_text(encoding="utf-8")
            for desc in check_pii(text):
                errors.append(f"[PII] {extra.relative_to(ROOT)}: contém {desc}")

    if errors:
        print(f"FALHA NA VALIDAÇÃO ({len(errors)} problema(s)):", file=sys.stderr)
        for err in errors:
            print(f"  - {err}", file=sys.stderr)
        return 1

    print(
        f"OK: {n_scripts} scripts shell, {n_guides} guias Markdown ({n_exec_blocks} blocos executáveis de comando único) e guias/legado/GuiaBaseDebian.txt validados sem falhas."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
