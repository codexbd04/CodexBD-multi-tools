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

HOST="raw.githubusercontent.com"
PATH_PART="/${REPO_USER}/${REPO_NAME}/${BRANCH}/CodexBD-multi-tools"
URL="https://${HOST}${PATH_PART}"

if [ -f "./CodexBD-multi-tools" ]; then
  SRC="$(cd "$(dirname "./CodexBD-multi-tools")" && pwd)/$(basename "./CodexBD-multi-tools")"
  DST="$(cd "$(dirname "$TARGET")" && pwd)/$(basename "$TARGET")"
  if [ "$SRC" != "$DST" ]; then
    cp "$SRC" "$DST"
  elif command -v curl >/dev/null 2>&1; then
    curl -gfsSL "$URL" -o "$TARGET"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$TARGET" "$URL"
  fi
else
  if command -v curl >/dev/null 2>&1; then
    curl -gfsSL "$URL" -o "$TARGET"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$TARGET" "$URL"
  else
    echo "Install curl or wget first."
    exit 1
  fi
fi

chmod +x "$TARGET"

BASHRC="$HOME/.bashrc"
ALIAS_LINE="alias lens='${PY_BIN} $TARGET'"
touch "$BASHRC"
if ! grep -q "alias lens=" "$BASHRC" 2>/dev/null; then
  printf '\n%s\n' "$ALIAS_LINE" >> "$BASHRC"
fi

exec "$PY_BIN" "$TARGET"
