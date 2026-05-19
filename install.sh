#!/usr/bin/env bash
# prism installer — refract the prompt before you build
# usage:
#   curl -fsSL https://prism.dashable.dev/install.sh | bash
#   curl -fsSL https://prism.dashable.dev/install.sh | bash -s -- --ref main
#
# what this does:
#   1. checks for claude code installation
#   2. fetches SKILL.md from github.com/sboghossian/prism (default branch: main)
#   3. installs to ~/.claude/skills/prism/SKILL.md
#   4. verifies and prints next-step

set -euo pipefail

REPO="sboghossian/prism"
REF="main"
SKILL_DIR="${HOME}/.claude/skills/prism"
RAW_BASE="https://raw.githubusercontent.com/${REPO}"

# parse args
while [[ $# -gt 0 ]]; do
  case "$1" in
    --ref) REF="$2"; shift 2 ;;
    --dir) SKILL_DIR="$2"; shift 2 ;;
    -h|--help)
      cat <<EOF
prism installer

  --ref <branch|tag|sha>   install from a specific ref (default: main)
  --dir <path>             install to a specific dir (default: ~/.claude/skills/prism)
  -h, --help               this help
EOF
      exit 0 ;;
    *) echo "unknown arg: $1" >&2; exit 1 ;;
  esac
done

echo "→ prism installer"
echo "  repo:  ${REPO}@${REF}"
echo "  dest:  ${SKILL_DIR}"
echo

# 1. preflight: claude code dir present?
if [[ ! -d "${HOME}/.claude" ]]; then
  cat >&2 <<EOF
✗ ~/.claude not found.
  prism is a Claude Code skill. install Claude Code first:
  https://docs.claude.com/en/docs/claude-code/setup
EOF
  exit 1
fi

# 2. preflight: curl available?
if ! command -v curl >/dev/null 2>&1; then
  echo "✗ curl not found. install curl and retry." >&2
  exit 1
fi

# 3. fetch SKILL.md
echo "→ fetching SKILL.md..."
mkdir -p "${SKILL_DIR}"
TMP="$(mktemp)"
trap 'rm -f "${TMP}"' EXIT

if ! curl -fsSL "${RAW_BASE}/${REF}/SKILL.md" -o "${TMP}"; then
  echo "✗ download failed. check network or try --ref main" >&2
  exit 1
fi

# 4. sanity check: frontmatter present
if ! head -2 "${TMP}" | grep -q "^name: prism$"; then
  echo "✗ downloaded file does not look like a valid prism SKILL.md" >&2
  exit 1
fi

mv "${TMP}" "${SKILL_DIR}/SKILL.md"
echo "✓ installed: ${SKILL_DIR}/SKILL.md"
echo

# 5. next-step
cat <<EOF
done. in claude code, try:

  /prism build me a tool that helps lawyers work faster --mode=app --tone=savage

modes:    app · landing · mobile · library · essay · novel · talk · image
          video · business · legal · life · dataset · event · brand · campaign
          course · podcast

personas: direct · savage · geek · poet · mentor · surgeon · drill-sergeant
          philosopher · comedian · oracle · peer · freeform

docs:     https://prism.dashable.dev
repo:     https://github.com/${REPO}
EOF
