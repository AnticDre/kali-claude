#!/usr/bin/env bash
set -e

if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
  echo "[!] WARNING: ANTHROPIC_API_KEY not set. Claude Code will prompt for auth."
fi

echo "[+] Kali rolling on WSL2"
echo "[+] Claude Code: $(claude --version 2>/dev/null || echo not found)"
echo "[+] Workspace:   $(pwd)"
exec "$@"
