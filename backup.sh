#!/bin/bash

# 公众号写作技能备份脚本
# 用法：./backup.sh "更新说明"

BACKUP_DIR="/root/.openclaw/workspace/github-backup/wechat-official-backup"
SKILL_SRC="/root/.openclaw/workspace/skills/wechat-official"
OFFICIAL_SRC="/root/.openclaw/workspace/wechat-official"

echo "🔄 开始备份公众号写作技能..."

# 复制最新文件
echo "📦 复制技能文件..."
cp "$SKILL_SRC/SKILL.md" "$BACKUP_DIR/skills/wechat-official/"

echo "📦 复制索引库和选题..."
cp "$OFFICIAL_SRC/published-index.md" "$BACKUP_DIR/wechat-official/"
cp "$OFFICIAL_SRC/content-plan-50.md" "$BACKUP_DIR/wechat-official/"

echo "📦 复制版本归档..."
cp -r "$OFFICIAL_SRC/versions/"* "$BACKUP_DIR/wechat-official/versions/"

echo "📦 复制已发表文章..."
cp "$OFFICIAL_SRC/published-articles/"*.md "$BACKUP_DIR/wechat-official/published-articles/" 2>/dev/null

# Git 提交
cd "$BACKUP_DIR"

echo "📝 Git 提交..."
git add .
git commit -m "$1"

echo "🚀 推送到 GitHub..."
git push

echo ""
echo "✅ 备份完成：$1"
echo "📂 备份位置：$BACKUP_DIR"
