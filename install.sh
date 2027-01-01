#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_SCRIPT="$SCRIPT_DIR/CodexBD-multi-tools"
TARGET="$HOME/CodexBD-multi-tools"

CYAN="\033[96m"
GREEN="\033[92m"
YELLOW="\033[93m"
RED="\033[91m"
RESET="\033[0m"

echo -e "${CYAN}[*] Installing CodexBD-multi-tools...${RESET}"

if [ ! -f "$SRC_SCRIPT" ]; then
    echo -e "${RED}[!] Error: CodexBD-multi-tools not found in $SCRIPT_DIR${RESET}"
    exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
    echo -e "${RED}[!] Error: python3 is not installed.${RESET}"
    echo -e "${YELLOW}[i] On Termux run: pkg install python${RESET}"
    exit 1
fi

# Backup existing script if present
if [ -f "$TARGET" ]; then
    cp "$TARGET" "${TARGET}.bak"
    echo -e "${YELLOW}[i] Backed up existing script to ${TARGET}.bak${RESET}"
fi

cp "$SRC_SCRIPT" "$TARGET"
chmod +x "$TARGET"

# Detect shell rc file (Termux/Linux bash or zsh)
SHELL_RC="$HOME/.bashrc"
if [ -n "${ZSH_VERSION-}" ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ "${SHELL##*/}" = "zsh" ] && [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
fi

touch "$SHELL_RC"

# Remove previous lens alias lines safely, then add fresh one
TMP_RC="$(mktemp)"
grep -vE '^[[:space:]]*alias lens=' "$SHELL_RC" > "$TMP_RC" || true
mv "$TMP_RC" "$SHELL_RC"
printf "\nalias lens='python3 %s'\n" "$TARGET" >> "$SHELL_RC"

echo -e "${GREEN}[+] Installed to: $TARGET${RESET}"
echo -e "${GREEN}[+] Alias 'lens' added to: $SHELL_RC${RESET}"
echo -e "${YELLOW}[>] Run: source $SHELL_RC && lens${RESET}"

