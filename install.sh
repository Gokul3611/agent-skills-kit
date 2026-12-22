#!/usr/bin/env bash
set -euo pipefail

# agent-skills-kit installer for Claude Code, Codex, and Antigravity (AGY)
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/Gokul3611/agent-skills-kit/main/install.sh | bash
#   bash install.sh [--target all|claude|codex|agy] [--skip-rules] [--update]

REPO_RAW="https://raw.githubusercontent.com/Gokul3611/agent-skills-kit/main"
KIT_DIR="${HOME}/.agent-skills-kit"
REPOS_DIR="${KIT_DIR}/repos"
TARGET="all"
SKIP_RULES=0
UPDATE=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-all}"
      shift 2
      ;;
    --skip-rules)
      SKIP_RULES=1
      shift
      ;;
    --update)
      UPDATE=1
      shift
      ;;
    -h|--help)
      echo "Usage: install.sh [--target all|claude|codex|agy] [--skip-rules] [--update]"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

case "$TARGET" in
  all|claude|codex|agy) ;;
  *)
    echo "Invalid --target '$TARGET'. Choose: all, claude, codex, agy" >&2
    exit 1
    ;;
esac

if ! command -v git >/dev/null 2>&1; then
  echo "Error: git is required. Install git and retry." >&2
  exit 1
fi

SKILLS=(
  "superpowers|https://github.com/obra/superpowers.git"
  "mattpocock-skills|https://github.com/mattpocock/skills.git"
  "addyosmani-agent-skills|https://github.com/addyosmani/agent-skills.git"
  "andrej-karpathy-skills|https://github.com/multica-ai/andrej-karpathy-skills.git"
  "ponytail|https://github.com/DietrichGebert/ponytail.git"
  "caveman|https://github.com/JuliusBrussee/caveman.git"
  "everything-claude-code|https://github.com/affaan-m/ECC.git"
  "anthropic-skills|https://github.com/anthropics/skills.git"
  "ui-ux-pro-max|https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git"
  "impeccable|https://github.com/pbakaus/impeccable.git"
  "graphify|https://github.com/Graphify-Labs/graphify.git"
  "understand-anything|https://github.com/KnowifyLab/Understand-Anything.git"
)

mkdir -p "$REPOS_DIR"

echo "==> Downloading/updating ${#SKILLS[@]} skill repositories into ${REPOS_DIR}"
for entry in "${SKILLS[@]}"; do
  name="${entry%%|*}"
  url="${entry##*|}"
  dest="${REPOS_DIR}/${name}"
  if [[ -d "${dest}/.git" ]]; then
    if [[ "$UPDATE" -eq 1 ]]; then
      echo "  [update] ${name}"
      git -C "$dest" pull --ff-only --quiet || echo "  [warn] failed to update ${name}, keeping existing copy"
    else
      echo "  [skip]   ${name} (already cloned; pass --update to pull)"
    fi
  else
    echo "  [clone]  ${name}"
    git clone --depth 1 --quiet "$url" "$dest" || echo "  [warn] failed to clone ${name}"
  fi
done

link_skills() {
  local label="$1"
  local skills_dir="$2"
  echo "==> Linking skills for ${label} -> ${skills_dir}"
  mkdir -p "$skills_dir"
  for entry in "${SKILLS[@]}"; do
    name="${entry%%|*}"
    src="${REPOS_DIR}/${name}"
    dst="${skills_dir}/${name}"
    [[ -d "$src" ]] || continue
    if [[ -L "$dst" ]]; then
      rm -f "$dst"
    elif [[ -e "$dst" ]]; then
      echo "  [skip]   ${dst} exists (not a symlink)"
      continue
    fi
    ln -s "$src" "$dst" || cp -R "$src" "$dst"
  done
}

apply_rules() {
  local label="$1"
  local rules_file="$2"
  local src_rules="$3"
  local start_marker="<!-- BEGIN agent-skills-kit -->"
  local end_marker="<!-- END agent-skills-kit -->"

  mkdir -p "$(dirname "$rules_file")"
  if [[ -f "$rules_file" ]]; then
    cp "$rules_file" "${rules_file}.bak"
  else
    : > "$rules_file"
  fi

  local tmp
  tmp="$(mktemp)"
  awk -v s="$start_marker" -v e="$end_marker" '
    $0 == s { skip = 1; next }
    $0 == e { skip = 0; next }
    !skip { print }
  ' "$rules_file" > "$tmp"

  {
    printf "\n%s\n" "$start_marker"
    cat "$src_rules"
    printf "\n%s\n" "$end_marker"
  } >> "$tmp"

  mv "$tmp" "$rules_file"
  echo "==> Updated rules for ${label} -> ${rules_file} (backup: ${rules_file}.bak)"
}

RULES_TMP=""
if [[ "$SKIP_RULES" -eq 0 ]]; then
  RULES_TMP="$(mktemp)"
  trap 'rm -f "$RULES_TMP"' EXIT
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-}")" 2>/dev/null && pwd || true)"
  if [[ -n "$SCRIPT_DIR" && -f "${SCRIPT_DIR}/rules/CORE_RULES.md" ]]; then
    cp "${SCRIPT_DIR}/rules/CORE_RULES.md" "$RULES_TMP"
  elif command -v curl >/dev/null 2>&1; then
    curl -fsSL "${REPO_RAW}/rules/CORE_RULES.md" -o "$RULES_TMP"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$RULES_TMP" "${REPO_RAW}/rules/CORE_RULES.md"
  else
    echo "Error: curl or wget required to fetch CORE_RULES.md (or pass --skip-rules)." >&2
    exit 1
  fi
fi

if [[ "$TARGET" == "all" || "$TARGET" == "claude" ]]; then
  link_skills "Claude Code" "${HOME}/.claude/skills"
  [[ "$SKIP_RULES" -eq 0 ]] && apply_rules "Claude Code" "${HOME}/.claude/CLAUDE.md" "$RULES_TMP"
fi

if [[ "$TARGET" == "all" || "$TARGET" == "codex" ]]; then
  link_skills "Codex" "${HOME}/.codex/skills"
  [[ "$SKIP_RULES" -eq 0 ]] && apply_rules "Codex" "${HOME}/.codex/AGENTS.md" "$RULES_TMP"
fi

if [[ "$TARGET" == "all" || "$TARGET" == "agy" ]]; then
  link_skills "Antigravity (AGY)" "${HOME}/.gemini/config/skills"
  [[ "$SKIP_RULES" -eq 0 ]] && apply_rules "Antigravity (AGY)" "${HOME}/.gemini/GEMINI.md" "$RULES_TMP"
fi

echo "==> Done. Restart Claude / Codex / Antigravity to load the new skills and rules."
