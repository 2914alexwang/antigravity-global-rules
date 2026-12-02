#!/usr/bin/env bash
# Antigravity 全局规则一键安装 / 同步更新脚本（macOS / Linux）
# 远程一键安装/更新：
#   curl -fsSL https://raw.githubusercontent.com/2914alexwang/antigravity-global-rules/main/install.sh | bash

set -euo pipefail

REPO_RAW_BASE="https://raw.githubusercontent.com/2914alexwang/antigravity-global-rules/main/rules"
TARGET_DIR="$HOME/.gemini/config/rules"
RULES=(
  "chinese-language.md"
  "review-mode-advisor.md"
  "anti-sycophancy-strict-qa.md"
  "self-verify-before-asking.md"
  "image-generation-quota.md"
  "idea-vault.md"
  "amazon-listing-overrides.md"
  "local-product-assets-first.md"
)

mkdir -p "$TARGET_DIR"

# 自动备份已有同名规则
STAMP="$(date +%Y%m%d_%H%M%S)"
BACKUP_DIR=""
for name in "${RULES[@]}"; do
  if [ -f "$TARGET_DIR/$name" ]; then
    if [ -z "$BACKUP_DIR" ]; then
      BACKUP_DIR="$TARGET_DIR/backup_$STAMP"
      mkdir -p "$BACKUP_DIR"
    fi
    cp -f "$TARGET_DIR/$name" "$BACKUP_DIR/$name"
  fi
done
if [ -n "$BACKUP_DIR" ]; then
  echo "已备份已有同名规则到：$BACKUP_DIR"
fi

SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

if [ -n "$SCRIPT_DIR" ] && [ -d "$SCRIPT_DIR/rules" ]; then
  echo "模式：本地目录导入 ($SCRIPT_DIR/rules)"
  for name in "${RULES[@]}"; do
    cp -f "$SCRIPT_DIR/rules/$name" "$TARGET_DIR/$name"
    echo "  [OK] 已导入 $name"
  done
else
  echo "模式：GitHub 在线拉取 ($REPO_RAW_BASE)"
  for name in "${RULES[@]}"; do
    curl -fsSL "$REPO_RAW_BASE/$name" -o "$TARGET_DIR/$name"
    echo "  [OK] 已同步 $name"
  done
fi

echo ""
echo "全部 ${#RULES[@]} 条 Antigravity 全局规则已同步完成！请新开一个 Antigravity 对话以生效。"
