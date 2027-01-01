#!/usr/bin/env bash
set -e

REPO_USER="codexbd04"
REPO_NAME="CodexBD-multi-tools"
BRANCH="main"
TARGET="$HOME/CodexBD-multi-tools"

if command -v python3 >/dev/null 2>&1; then
  PY_BIN="python3"
elif command -v python >/dev/null 2>&1; then
  PY_BIN="python"
else
  echo "Python 3 is required."
  exit 1
fi

if [ -f "./CodexBD-multi-tools" ]; then
  cp "./CodexBD-multi-tools" "$TARGET"
else
  HOST="raw.githubusercontent.com"
  PATH_PART="/${REPO_USER}/${REPO_NAME}/${BRANCH}/CodexBD-multi-tools"
  if command -v curl >/dev/null 2>&1; then
    curl -gfsSL "https://${HOST}${PATH_PART}" -o "$TARGET"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$TARGET" "https://${HOST}${PATH_PART}"
  else
    echo "Install curl or wget first."
    exit 1
  fi
fi

chmod +x "$TARGET"

BASHRC="$HOME/.bashrc"
ALIAS_LINE="alias lens='${PY_BIN}$TARGET'"
touch "$BASHRC"
if ! grep -q "alias lens=" "$BASHRC" 2>/dev/null; then
  printf '\n%s\n' "$ALIAS_LINE" >> "$BASHRC"
fi

exec "$PY_BIN" "$TARGET"
