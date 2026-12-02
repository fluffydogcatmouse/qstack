#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$HOME/.agents/skills"

mkdir -p "$DEST"
for src in "$REPO_DIR"/skills/q-*; do
  [ -d "$src" ] || continue
  name="$(basename "$src")"
  if [ -e "$DEST/$name" ] && [ ! -L "$DEST/$name" ]; then
    echo "跳过 $name：$DEST/$name 已存在且不是软链" >&2
    continue
  fi
  ln -sfn "$src" "$DEST/$name"
done
echo "已把 qstack 技能链接到 $DEST"
