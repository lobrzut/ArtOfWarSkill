#!/usr/bin/env bash
# ArtOfWarSkill — cross-tool installer (macOS / Linux)
# Usage: ./install.sh [cursor|claude|antigravity|all]

set -euo pipefail

TARGET="${1:-all}"
REPO="${REPO:-https://github.com/lobrzut/ArtOfWarSkill.git}"
SKILL_NAME="art-of-war-skill"

install_skill() {
  local base="$1"
  local dest="${base}/${SKILL_NAME}"
  mkdir -p "$base"
  if [ -d "$dest/.git" ]; then
    echo "Updating existing install at $dest"
    git -C "$dest" pull --ff-only || {
      rm -rf "$dest"
      git clone "$REPO" "$dest"
    }
  else
    git clone "$REPO" "$dest"
  fi
  echo "Installed to $dest"
}

paths_for_target() {
  case "$1" in
    cursor)
      echo "${HOME}/.cursor/skills"
      ;;
    claude)
      echo "${HOME}/.claude/skills"
      ;;
    antigravity)
      echo "${HOME}/.gemini/config/skills"    # official global (Antigravity docs)
      echo "${HOME}/.agents/skills"           # universal / OpenCode / many tools
      echo "${HOME}/.gemini/antigravity/skills" # legacy community path
      ;;
    all)
      paths_for_target cursor
      paths_for_target claude
      paths_for_target antigravity
      ;;
    *)
      echo "Usage: $0 [cursor|claude|antigravity|all]" >&2
      exit 1
      ;;
  esac
}

while IFS= read -r base; do
  [ -n "$base" ] || continue
  install_skill "$base"
done < <(paths_for_target "$TARGET" | awk '!seen[$0]++')

echo ""
echo "Art of War Skill installed ($TARGET). Restart your agent host."
echo "Try: 'Mam negocjację z dostawcą. Jak podejść strategicznie?'"
echo ""
echo "Brain MCP: get_skill('art-of-war-skill') after claude target install."
