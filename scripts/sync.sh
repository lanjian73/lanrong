#!/usr/bin/env bash
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ ! -d "$REPO_ROOT/.git" ]]; then
  echo "未找到 Git 仓库：$REPO_ROOT" >&2; exit 1
fi
cd "$REPO_ROOT"
branch="$(git branch --show-current)"
if [[ "$branch" != "main" ]]; then
  echo "当前分支是 '$branch'。请切换到 main 后再同步。" >&2; exit 1
fi
if [[ -n "$(git status --porcelain)" ]]; then
  echo "工作区有未提交修改。脚本不会覆盖它们。" >&2; exit 1
fi
git fetch origin main
git pull --ff-only origin main
echo "LANRONG 已同步到 origin/main。"
git log -1 --oneline
