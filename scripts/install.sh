#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="${QSTACK_SKILLS_DIR:-$HOME/.claude/skills}"

usage() {
  echo "用法: $0 [install|uninstall]"
  echo "环境变量 QSTACK_SKILLS_DIR 可覆盖目标目录（默认 ~/.claude/skills）。"
}

install_skills() {
  mkdir -p "$SKILLS_DIR"
  local count=0
  for src in "$REPO_DIR"/skills/q-*; do
    [ -d "$src" ] || continue
    local name dest
    name="$(basename "$src")"
    dest="$SKILLS_DIR/$name"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
      echo "跳过 $name：$dest 已存在且不是软链" >&2
      continue
    fi
    ln -sfn "$src" "$dest"
    count=$((count + 1))
  done
  echo "已链接 $count 个技能到 $SKILLS_DIR"
}

uninstall_skills() {
  local count=0
  for src in "$REPO_DIR"/skills/q-*; do
    [ -d "$src" ] || continue
    local name dest
    name="$(basename "$src")"
    dest="$SKILLS_DIR/$name"
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      rm "$dest"
      count=$((count + 1))
    elif [ -L "$dest" ]; then
      echo "跳过 $name：软链指向别处" >&2
    fi
  done
  echo "已移除 $count 个指向本仓库的技能软链"
}

case "${1:-install}" in
  install) install_skills ;;
  uninstall) uninstall_skills ;;
  -h|--help|help) usage ;;
  *) usage; exit 1 ;;
esac
