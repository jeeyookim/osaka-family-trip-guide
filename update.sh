#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_SRC="$HOME/Downloads/Osaka family trip guide.html"
SRC="${1:-$DEFAULT_SRC}"
MSG="${2:-Update Osaka family trip guide ($(date '+%Y-%m-%d %H:%M'))}"

if [[ ! -f "$SRC" ]]; then
  echo "Error: file not found: $SRC" >&2
  echo "Usage: ./update.sh [path/to/exported-guide.html] [commit message]" >&2
  exit 1
fi

if ! grep -qi '<!doctype html' "$SRC"; then
  echo "Error: $SRC does not look like an HTML document." >&2
  exit 1
fi

cp "$SRC" "$SCRIPT_DIR/index.html"
cd "$SCRIPT_DIR"

if git diff --quiet -- index.html; then
  echo "No changes detected in index.html — site is already up to date."
  exit 0
fi

git diff --stat -- index.html
git add index.html
git commit -m "$MSG"
git push

echo ""
echo "Pushed! GitHub Pages will update shortly at:"
echo "https://jeeyookim.github.io/osaka-family-trip-guide/"
