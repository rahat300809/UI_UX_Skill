#!/usr/bin/env bash
# Universal 1-Command Installer for UI_UX_Skill Suite
# Supports: Antigravity, Claude Code, Cursor, Codex, Gemini CLI, Windsurf, or --target all
# Usage:
#   bash install.sh                    # Auto-detects installed agent platforms (or installs Antigravity + Claude + Cursor + Codex)
#   bash install.sh --target antigravity
#   bash install.sh --target claude --with-cli
#   bash install.sh --target all --with-cli
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="auto"
WITH_CLI=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="${2:-auto}"; shift 2 ;;
    --with-cli) WITH_CLI=1; shift ;;
    -h|--help)
      echo "Usage: bash install.sh [--target auto|all|antigravity|claude|cursor|codex|gemini|windsurf] [--with-cli]"
      exit 0 ;;
    *) shift ;;
  esac
done

MARKER_START="<!-- UI_UX_SKILL_PIPELINE_START -->"
MARKER_END="<!-- UI_UX_SKILL_PIPELINE_END -->"

append_pipeline_block() {
  local dest_file="$1"
  mkdir -p "$(dirname "$dest_file")"
  touch "$dest_file"
  if grep -q "$MARKER_START" "$dest_file" 2>/dev/null; then
    echo "  [skip] Pipeline block already present in $dest_file"
    return
  fi
  {
    echo ""
    echo "$MARKER_START"
    cat "$REPO_ROOT/rules/HUMANIZED_UI_PIPELINE.md"
    echo "$MARKER_END"
  } >> "$dest_file"
  echo "  [ok] Appended Auto-Routing UI/UX Pipeline -> $dest_file"
}

copy_all_skills() {
  local skills_dest="$1"
  mkdir -p "$skills_dest"
  for pdir in "$REPO_ROOT/plugins"/*; do
    [ -d "$pdir/skills" ] || continue
    # Handle both plugins/foo/skills/<skill>/SKILL.md and plugins/ui-ux-pro-max-plugin/skills/SKILL.md
    if [ -f "$pdir/skills/SKILL.md" ]; then
      local sname="$(basename "$pdir" | sed 's/-plugin$//')"
      rm -rf "$skills_dest/$sname"
      cp -R "$pdir/skills" "$skills_dest/$sname"
    else
      for sdir in "$pdir/skills"/*; do
        [ -d "$sdir" ] || continue
        local sname="$(basename "$sdir")"
        rm -rf "$skills_dest/$sname"
        cp -R "$sdir" "$skills_dest/$sname"
      done
    fi
  done
  echo "  [ok] Installed all 6 skill bundles -> $skills_dest"
}

install_antigravity() {
  echo "[Antigravity] Installing global plugins -> $HOME/.gemini/config/plugins/"
  mkdir -p "$HOME/.gemini/config/plugins"
  for pdir in "$REPO_ROOT/plugins"/*; do
    [ -d "$pdir" ] || continue
    local pname="$(basename "$pdir")"
    rm -rf "$HOME/.gemini/config/plugins/$pname"
    cp -R "$pdir" "$HOME/.gemini/config/plugins/$pname"
  done
  echo "  [ok] Installed 6 global Antigravity plugins (astryx, hallmark, unslop, hairline, ui-ux-pro-max-plugin, graphify-plugin)"
}

install_claude() {
  echo "[Claude Code] Installing global skills & CLAUDE.md pipeline..."
  copy_all_skills "$HOME/.claude/skills"
  append_pipeline_block "$HOME/.claude/CLAUDE.md"
}

install_cursor() {
  echo "[Cursor] Installing global skills & rules..."
  copy_all_skills "$HOME/.cursor/skills"
  mkdir -p "$HOME/.cursor/rules"
  cp "$REPO_ROOT/rules/HUMANIZED_UI_PIPELINE.md" "$HOME/.cursor/rules/humanized-ui-pipeline.mdc"
  echo "  [ok] Installed Cursor global rule -> $HOME/.cursor/rules/humanized-ui-pipeline.mdc"
}

install_codex() {
  echo "[Codex / OpenAI Agents] Installing global skills & AGENTS.md..."
  copy_all_skills "$HOME/.codex/skills"
  append_pipeline_block "$HOME/.codex/AGENTS.md"
}

install_gemini_cli() {
  echo "[Gemini CLI] Installing global skills & GEMINI.md..."
  copy_all_skills "$HOME/.gemini/skills"
  append_pipeline_block "$HOME/.gemini/GEMINI.md"
}

install_windsurf() {
  echo "[Windsurf] Installing global pipeline rule..."
  append_pipeline_block "$HOME/.codeium/windsurf/memories/global_rules.md"
}

case "$TARGET" in
  antigravity) install_antigravity ;;
  claude)      install_claude ;;
  cursor)      install_cursor ;;
  codex)       install_codex ;;
  gemini)      install_gemini_cli ;;
  windsurf)    install_windsurf ;;
  all)
    install_antigravity
    install_claude
    install_cursor
    install_codex
    install_gemini_cli
    install_windsurf
    ;;
  auto)
    installed_any=0
    if [ -d "$HOME/.gemini/config" ] || [ -d "$HOME/.gemini/antigravity" ]; then install_antigravity; installed_any=1; fi
    if [ -d "$HOME/.claude" ]; then install_claude; installed_any=1; fi
    if [ -d "$HOME/.cursor" ]; then install_cursor; installed_any=1; fi
    if [ -d "$HOME/.codex" ]; then install_codex; installed_any=1; fi
    if [ -d "$HOME/.codeium/windsurf" ]; then install_windsurf; installed_any=1; fi
    if [ "$installed_any" -eq 0 ]; then
      install_antigravity
      install_claude
      install_cursor
    fi
    ;;
  *)
    echo "Unknown target: $TARGET" >&2
    exit 1 ;;
esac

if [ "$WITH_CLI" -eq 1 ]; then
  if command -v npm >/dev/null 2>&1; then
    echo "[CLI] Installing @astryxdesign/cli globally..."
    npm install -g @astryxdesign/cli
  else
    echo "[CLI] npm not found — skipping @astryxdesign/cli global install."
  fi
fi

echo ""
echo "Done! All UI/UX skills & auto-routing pipeline rules are now active across your projects."
