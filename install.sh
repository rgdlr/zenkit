#!/usr/bin/env bash
set -euo pipefail

REPO="rgdlr/zenkit"
REF="${ZENKIT_REF:-main}"
AGENT="auto"
SCOPE="global"
DRY_RUN=false
TMP_DIR=""

cleanup() {
  if [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

die() {
  echo "Error: $*" >&2
  exit 1
}

usage() {
  cat <<'EOF'
zenkit installer

Usage:
  install.sh [--agent <name>] [--global | --project] [--dry-run]

Options:
  --agent <name>   antigravity | claude | opencode | codex | pi | cursor | all | auto (default: auto)
  --global         Install for the current user (default)
  --project        Install into the current project directory
  --dry-run        Show planned actions without writing files
  -h, --help       Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agent)
      [[ $# -ge 2 ]] || die "Missing value for --agent"
      AGENT="$2"
      shift 2
      ;;
    --global)
      SCOPE="global"
      shift
      ;;
    --project|--local)
      SCOPE="project"
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      die "Unknown option: $1"
      ;;
  esac
done

run_cmd() {
  if $DRY_RUN; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

resolve_source() {
  local script_dir=""
  if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
    script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  fi
  if [[ -n "$script_dir" && -f "$script_dir/plugin.json" && -d "$script_dir/skills" ]]; then
    echo "$script_dir"
    return
  fi

  command -v curl >/dev/null 2>&1 || die "curl is required"
  command -v tar >/dev/null 2>&1 || die "tar is required"

  TMP_DIR="$(mktemp -d)"
  curl -fsSL "https://github.com/$REPO/archive/refs/heads/$REF.tar.gz" | tar xz --strip-components=1 -C "$TMP_DIR"
  echo "$TMP_DIR"
}

install_rules_file() {
  local src="$1"
  local dest="$2"
  if $DRY_RUN; then
    echo "[dry-run] install rules -> $dest"
    return
  fi
  mkdir -p "$(dirname "$dest")"
  if [[ -f "$dest" ]]; then
    if grep -q "Web Workflow (\`zenkit\`)" "$dest" 2>/dev/null; then
      echo "  rules already present in $dest"
      return
    fi
    printf '\n' >> "$dest"
    cat "$src" >> "$dest"
    echo "  appended rules to $dest"
  else
    cp "$src" "$dest"
    echo "  installed rules -> $dest"
  fi
}

install_skills_dir() {
  local src_root="$1"
  local dest_dir="$2"
  run_cmd mkdir -p "$dest_dir"
  for skill in "$src_root"/skills/zenkit-*; do
    [[ -d "$skill" ]] || continue
    local name
    name="$(basename "$skill")"
    run_cmd rm -rf "$dest_dir/$name"
    run_cmd cp -R "$skill" "$dest_dir/$name"
  done
  echo "  installed skills -> $dest_dir"
}

install_antigravity() {
  local src="$1"
  local dest=".agents/plugins/zenkit"
  [[ "$SCOPE" == "global" ]] && dest="$HOME/.gemini/config/plugins/zenkit"
  run_cmd mkdir -p "$dest/docs"
  run_cmd cp "$src/plugin.json" "$dest/"
  run_cmd rm -rf "$dest/rules" "$dest/skills" "$dest/docs/assets"
  run_cmd cp -R "$src/rules" "$src/skills" "$dest/"
  run_cmd cp -R "$src/docs/assets" "$dest/docs/"
  echo "  installed Antigravity plugin -> $dest"
}

install_for_agent() {
  local target="$1"
  local src="$2"
  local skills_dest=""
  local rules_dest=""

  echo "Installing zenkit for $target ($SCOPE)..."

  if [[ "$target" == "antigravity" ]]; then
    install_antigravity "$src"
    return
  fi

  case "$target:$SCOPE" in
    claude:global)    skills_dest="$HOME/.claude/skills";         rules_dest="$HOME/.claude/CLAUDE.md" ;;
    claude:project)   skills_dest=".claude/skills";               rules_dest="CLAUDE.md" ;;
    opencode:global)  skills_dest="$HOME/.config/opencode/skills"; rules_dest="$HOME/.config/opencode/AGENTS.md" ;;
    opencode:project) skills_dest=".opencode/skills";             rules_dest="AGENTS.md" ;;
    codex:global)     skills_dest="$HOME/.agents/skills";         rules_dest="$HOME/.codex/AGENTS.md" ;;
    codex:project)    skills_dest=".agents/skills";               rules_dest="AGENTS.md" ;;
    pi:global)        skills_dest="$HOME/.pi/agent/skills";       rules_dest="$HOME/.pi/agent/AGENTS.md" ;;
    pi:project)       skills_dest=".pi/skills";                   rules_dest="AGENTS.md" ;;
    cursor:global)    skills_dest="$HOME/.cursor/skills" ;;
    cursor:project)   skills_dest=".agents/skills";               rules_dest="AGENTS.md" ;;
    *)                die "Unsupported agent: $target" ;;
  esac

  install_skills_dir "$src" "$skills_dest"
  [[ -n "$rules_dest" ]] && install_rules_file "$src/rules/AGENTS.md" "$rules_dest"
}

detect_agents() {
  local found=()
  [[ -d "$HOME/.gemini" ]] && found+=("antigravity")
  [[ -d "$HOME/.claude" ]] && found+=("claude")
  [[ -d "$HOME/.config/opencode" ]] && found+=("opencode")
  [[ -d "$HOME/.codex" ]] && found+=("codex")
  [[ -d "$HOME/.pi" ]] && found+=("pi")
  [[ -d "$HOME/.cursor" ]] && found+=("cursor")
  [[ ${#found[@]} -eq 0 ]] && found+=("antigravity")
  echo "${found[*]}"
}

SRC_DIR="$(resolve_source)"
TARGETS=()

if [[ "$AGENT" == "all" ]]; then
  TARGETS=(antigravity claude opencode codex pi cursor)
elif [[ "$AGENT" == "auto" ]]; then
  read -r -a TARGETS <<< "$(detect_agents)"
else
  TARGETS=("$AGENT")
fi

for target in "${TARGETS[@]}"; do
  install_for_agent "$target" "$SRC_DIR"
done

echo "Done."
