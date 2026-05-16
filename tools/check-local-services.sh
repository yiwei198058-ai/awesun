#!/usr/bin/env bash
set -u

export PATH="$HOME/.local/bin:$HOME/.homebrew/bin:$HOME/.homebrew/sbin:$PATH"

check() {
  local name="$1"
  shift

  printf '\n== %s ==\n' "$name"
  "$@"
}

check "Codex" codex --version
check "VS Code" code --version
check "Node.js" node --version
check "npm" npm --version
check "Git" git --version
check "GitHub CLI" gh --version
check "Python" python3 --version
check "pip" pip3 --version
check "jq" jq --version
check "Homebrew" brew --version
check "Docker CLI" docker --version
check "Docker Compose" docker compose version
check "Docker Containers" docker ps
