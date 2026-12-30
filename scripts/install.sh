#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SKILLS_SRC="${REPO_ROOT}/skills"

TARGET="all"
MODE="symlink"
ACTION="install"
DRY_RUN=0
COPY_MARKER=".hookup-skill-managed"
OWNER="Super-Stud/hookup-skill"

usage() {
  cat <<'EOF'
Usage: ./scripts/install.sh [options]

Install or uninstall all 11 hookup-skill skills.

Options:
  --target <name>  Destination tool directory (default: all)
                   Supported targets:
                     claude     ~/.claude/skills
                     codex      ~/.agents/skills
                     gemini     ~/.gemini/skills
                     opencode   ~/.config/opencode/skills
                     cursor     ~/.cursor/skills
                     workbuddy  ~/.workbuddy/skills
                     codebuddy  ~/.codebuddy/skills
                     openclaw   ~/.openclaw/skills
                     agents     ~/.agents/skills (shared AgentSkills path)
                     all        claude + codex + gemini + agents
  --copy           Copy skill folders instead of symlinking
  --uninstall      Remove only links to this checkout and marked copies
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
    DEST_DIRS=("${HOME}/.agents/skills")
    if [[ "$ACTION" == "uninstall" ]]; then
      DEST_DIRS+=("${HOME}/.codex/skills")
    fi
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
    DEST_DIRS=("${HOME}/.claude/skills" "${HOME}/.gemini/skills" "${HOME}/.agents/skills")
    if [[ "$ACTION" == "uninstall" ]]; then
      DEST_DIRS+=("${HOME}/.codex/skills")
    fi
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
  if [[ -f "$skill_dir/SKILL.md" && ! -L "$skill_dir/SKILL.md" ]]; then
    SKILLS+=("$(basename "$skill_dir")")
  fi
done < <(find "$SKILLS_SRC" -mindepth 1 -maxdepth 1 -type d \( -name hookup -o -name 'hookup-*' \) | sort)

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
    receipt="${OWNER}:${skill}"

    if [[ "$ACTION" == "uninstall" ]]; then
      if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
        if [[ "$DRY_RUN" -eq 1 ]]; then
          echo "  [dry-run] unlink ${dst}"
        else
          rm "$dst"
          echo "  unlinked ${dst}"
        fi
      elif [[ ! -L "$dst" && -d "$dst" && ! -L "$dst/$COPY_MARKER" && -f "$dst/$COPY_MARKER" ]] &&
           [[ "$(<"$dst/$COPY_MARKER")" == "$receipt" ]]; then
        if [[ "$DRY_RUN" -eq 1 ]]; then
          echo "  [dry-run] remove managed copy ${dst}"
        else
          rm -rf "$dst"
          echo "  removed managed copy ${dst}"
        fi
      elif [[ -L "$dst" || -e "$dst" ]]; then
        echo "  skip (not managed by this installer) ${dst}"
      else
        echo "  skip (not installed) ${dst}"
      fi
      continue
    fi

    if [[ -L "$dst" || -e "$dst" ]]; then
      if [[ "$MODE" == "symlink" && -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
        echo "  already linked ${dst}"
      else
        echo "  skip (destination exists; left unchanged) ${dst}"
      fi
      continue
    fi

    if [[ "$DRY_RUN" -eq 1 ]]; then
      if [[ "$MODE" == "symlink" ]]; then
        echo "  [dry-run] link ${dst} -> ${src}"
      else
        echo "  [dry-run] create managed copy ${dst}"
      fi
    elif [[ "$MODE" == "symlink" ]]; then
      ln -s "$src" "$dst"
      echo "  linked ${skill} -> ${dst}"
    else
      # Reserve the path before copying so an existing directory is never merged.
      mkdir "$dst"
      if cp -R "$src/." "$dst" && (set -o noclobber; printf '%s\n' "$receipt" > "$dst/$COPY_MARKER"); then
        echo "  copied ${skill} -> ${dst}"
      else
        echo "Error: copy did not complete; inspect ${dst} before retrying." >&2
        exit 1
      fi
    fi
  done
done

echo ""
echo "Done."
