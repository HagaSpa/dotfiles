#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Source path only: destination is ~/{source}
# source:destination: destination differs from ~/{source}
entries=(
  .config/amethyst/amethyst.yml
  .config/fd/config
  .config/ghostty/config
  .config/herdr/config.toml
  .config/herdr/yazi-picker.sh
  .config/karabiner/HRM.md
  .config/karabiner/karabiner.json
  .config/lazygit/config.yml
  .config/nvim
  .config/sheldon/plugins.toml
  .config/tmux/yazi-picker.sh
  .config/yazi/init.lua
  .config/yazi/keymap.toml
  .config/yazi/package.toml
  .config/yazi/yazi.toml
  .config/zed/keymap.json
  .config/zed/settings.json
  .config/zsh/alias.sh
  .config/zsh/command.sh
  .config/zsh/hosts/work.sh
  .gitconfig
  .gitconfig-olta
  .mise.toml
  .zshenv
  .zshrc
  ".config/starship/starship.toml:~/.config/starship.toml"
  ".config/tmux/tmux.conf:~/.tmux.conf"
  "docs/terminal-workflow.md:~/.config/tmux/terminal-workflow.md"
  ".config/claude/settings.json:~/.claude/settings.json"
  ".config/claude/commands:~/.claude/commands"
  ".config/claude/skills/learn-phase:~/.claude/skills/learn-phase"
  ".config/claude/skills/learn-step:~/.claude/skills/learn-step"
  ".config/claude/skills/learn-review:~/.claude/skills/learn-review"
  ".config/claude/skills/learn-close:~/.claude/skills/learn-close"
)

to_pair() {
  if [[ "$1" == *:* ]]; then
    echo "$1"
  else
    echo "$1:~/$1"
  fi
}

link() {
  local src="$SCRIPT_DIR/$1"
  local dst
  dst=$(eval echo "$2")

  mkdir -p "$(dirname "$dst")"

  if [[ -L "$dst" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
    echo "skip: $dst"
    return
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    mv "$dst" "${dst}.bak"
    echo "backup: $dst"
  fi

  ln -s "$src" "$dst"
  echo "link: $dst -> $src"
}

if [[ "${1:-}" == "--list" ]]; then
  for entry in "${entries[@]}"; do
    to_pair "$entry"
  done
  exit 0
fi

for entry in "${entries[@]}"; do
  IFS=":" read -r src dst <<<"$(to_pair "$entry")"
  link "$src" "$dst"
done
