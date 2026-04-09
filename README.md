# kali-claude (WSL2)

Kali rolling + Claude Code in one container, hosted on Windows via WSL2 (Ubuntu host).

## Quick start (inside WSL Ubuntu)

    export ANTHROPIC_API_KEY=sk-ant-...
    docker compose build
    docker compose run --rm kali

Inside the container:

    claude            # start Claude Code
    nmap -sV target   # use any top-10 tool
    w3m https://...   # quick terminal browsing
