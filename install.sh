#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# video-style-cloner — One-Command Installer for Claude Code (macOS / Linux)
# Repo: https://github.com/tarikulv4/video-style-cloner-skills
# ==============================================================================

REPO_OWNER="tarikulv4"
REPO_NAME="video-style-cloner-skills"
BRANCH="main"
SKILL_NAME="video-style-cloner"
TARGET_DIR="${HOME}/.claude/skills/${SKILL_NAME}"
TMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

echo ""
echo "=========================================================="
echo "  Installing Claude Skill: ${SKILL_NAME}"
echo "  Target: ${TARGET_DIR}"
echo "=========================================================="
echo ""

mkdir -p "${HOME}/.claude/skills"

ARCHIVE_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}/archive/refs/heads/${BRANCH}.tar.gz"

if command -v curl >/dev/null 2>&1; then
  echo "[1/3] Downloading from GitHub..."
  curl -fsSL "$ARCHIVE_URL" -o "${TMP_DIR}/repo.tar.gz"
elif command -v wget >/dev/null 2>&1; then
  echo "[1/3] Downloading from GitHub..."
  wget -qO "${TMP_DIR}/repo.tar.gz" "$ARCHIVE_URL"
else
  echo "Error: curl or wget is required to run this installer." >&2
  exit 1
fi

echo "[2/3] Extracting ${SKILL_NAME}..."
tar -xzf "${TMP_DIR}/repo.tar.gz" -C "$TMP_DIR"
SRC_DIR="${TMP_DIR}/${REPO_NAME}-${BRANCH}/skill/${SKILL_NAME}"

if [[ ! -f "${SRC_DIR}/SKILL.md" ]]; then
  echo "Error: SKILL.md not found in downloaded archive at ${SRC_DIR}." >&2
  exit 1
fi

# Clean previous installation if present
if [[ -d "$TARGET_DIR" ]]; then
  echo "  Updating existing installation at ${TARGET_DIR}..."
  rm -rf "$TARGET_DIR"
fi

echo "[3/3] Installing into ${TARGET_DIR}..."
cp -r "$SRC_DIR" "$TARGET_DIR"

echo ""
echo "SUCCESS! '${SKILL_NAME}' has been installed."
echo ""
echo "Next steps:"
echo "  1. Open Claude Code in your project folder."
echo "  2. Verify by asking:  What skills do you have?"
echo "  3. Start editing:     Edit my reel with video-style-cloner."
echo "                        Raw footage is in raw/, style reference is in reference/, B-roll is in broll/."
echo ""
