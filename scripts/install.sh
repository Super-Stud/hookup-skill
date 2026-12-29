#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SKILLS_SRC="${REPO_ROOT}/skills"

TARGET="all"
MODE="symlink"
ACTION="install"
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: ./scripts/install.sh [options]

Install or uninstall all 11 hookup-skill skills.

Options:
  --target <name>  Destination tool directory (default: all)
                   Supported targets:
                     claude     ~/.claude/skills
                     codex      ~/.codex/skills
                     gemini     ~/.gemini/skills
                     opencode   ~/.config/opencode/skills
                     cursor     ~/.cursor/skills
                     workbuddy  ~/.workbuddy/skills
                     codebuddy  ~/.codebuddy/skills
                     openclaw   ~/.openclaw/skills
                     agents     ~/.agents/skills (shared AgentSkills path)
                     all        claude + codex + gemini + agents
  --copy           Copy skill folders instead of symlinking
  --uninstall      Remove installed hookup* skills from target(s)
  --dry-run        Print planned actions without changing files
  -h, --help       Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      if [[ $# -lt 2 ]]; then
        echo "Error: --target requires a value" >&2
        exit 1
      fi
      TARGET="$2"
      shift 2
      ;;
    --copy)
      MODE="copy"
      shift
      ;;
    --uninstall)
      ACTION="uninstall"
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: unknown option '$1'" >&2
      usage >&2
      exit 1
      ;;
  esac
done

case "$TARGET" in
  claude)
    DEST_DIRS=("${HOME}/.claude/skills")
    ;;
  codex)
    DEST_DIRS=("${HOME}/.codex/skills")
    ;;
  gemini)
    DEST_DIRS=("${HOME}/.gemini/skills")
    ;;
  opencode)
    DEST_DIRS=("${HOME}/.config/opencode/skills")
    ;;
  cursor)
    DEST_DIRS=("${HOME}/.cursor/skills")
    ;;
  workbuddy)
    DEST_DIRS=("${HOME}/.workbuddy/skills")
    ;;
  codebuddy)
    DEST_DIRS=("${HOME}/.codebuddy/skills")
    ;;
  openclaw)
    DEST_DIRS=("${HOME}/.openclaw/skills")
    ;;
  agents)
    DEST_DIRS=("${HOME}/.agents/skills")
    ;;
  all)
    DEST_DIRS=("${HOME}/.claude/skills" "${HOME}/.codex/skills" "${HOME}/.gemini/skills" "${HOME}/.agents/skills")
    ;;
  *)
    echo "Error: invalid target '${TARGET}'. Run with --help to see supported targets." >&2
    exit 1
    ;;
esac

if [[ ! -d "$SKILLS_SRC" ]]; then
  echo "Error: skills directory not found at ${SKILLS_SRC}" >&2
  exit 1
fi

SKILLS=()
while IFS= read -r skill_dir; do
  SKILLS+=("$(basename "$skill_dir")")
done < <(find "$SKILLS_SRC" -mindepth 1 -maxdepth 1 -type d -name 'hookup*' | sort)

if [[ ${#SKILLS[@]} -eq 0 ]]; then
  echo "Error: no hookup* skills found in ${SKILLS_SRC}" >&2
  exit 1
fi

echo "Action: ${ACTION} | Target: ${TARGET} | Mode: ${MODE} | Dry-run: ${DRY_RUN}"
echo "Found ${#SKILLS[@]} skills: ${SKILLS[*]}"

for dest_root in "${DEST_DIRS[@]}"; do
  echo ""
  echo "Destination: ${dest_root}"
  if [[ "$ACTION" == "install" ]]; then
    if [[ "$DRY_RUN" -eq 1 ]]; then
      echo "  [dry-run] mkdir -p ${dest_root}"
    else
      mkdir -p "$dest_root"
    fi
  fi

  for skill in "${SKILLS[@]}"; do
    src="${SKILLS_SRC}/${skill}"
    dst="${dest_root}/${skill}"

    if [[ "$ACTION" == "uninstall" ]]; then
      if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "  [dry-run] remove ${dst}"
      elif [[ -L "$dst" || -e "$dst" ]]; then
        rm -rf "$dst"
        echo "  removed ${dst}"
      else
        echo "  skip (not installed) ${dst}"
      fi
      continue
    fi

    if [[ "$DRY_RUN" -eq 1 ]]; then
      if [[ "$MODE" == "symlink" ]]; then
        echo "  [dry-run] ln -sfn ${src} ${dst}"
      else
        echo "  [dry-run] cp -R ${src} ${dst}"
      fi
    else
      if [[ -L "$dst" || -e "$dst" ]]; then
        rm -rf "$dst"
      fi
      if [[ "$MODE" == "symlink" ]]; then
        ln -s "$src" "$dst"
        echo "  linked ${skill} -> ${dst}"
      else
        cp -R "$src" "$dst"
        echo "  copied ${skill} -> ${dst}"
      fi
    fi
  done
done

echo ""
echo "Done."
