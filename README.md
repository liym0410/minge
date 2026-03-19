# 公众号写作技能备份

**版本：** v26.0  
**最后更新：** 2026-03-19

---

## 📦 文件结构

```
wechat-official-backup/
├── skills/
│   └── wechat-official/
│       └── SKILL.md              # 核心技能文件（唯一权威）
├── wechat-official/
│   ├── published-index.md        # 索引库（查重用）
│   ├── content-plan-50.md        # 选题计划（参考用）
│   ├── published-articles/       # 已发表文章
│   │   └── *.md
│   └── versions/
│       ├── CHANGELOG.md          # 版本变更日志
│       └── v26.0/
│           ├── SKILL.md
│           └── content-plan-50.md
└── README.md                      # 本文件
```

---

## 🔄 备份到 GitHub

### 首次备份

```bash
# 1. 进入备份目录
cd /path/to/wechat-official-backup

# 2. 初始化 Git
git init

# 3. 添加所有文件
git add .

# 4. 提交
git commit -m "初始备份 v26.0"

# 5. 关联 GitHub 仓库（先创建空仓库）
git remote add origin https://github.com/你的用户名/wechat-official-backup.git

# 6. 推送
git push -u origin main
```

### 后续更新

```bash
# 1. 更新文件后
git add .
git commit -m "更新到 v26.1 - 描述改动内容"
git push
```

---

## 📥 从 GitHub 恢复

### 恢复到本地

```bash
# 1. 克隆仓库
git clone https://github.com/你的用户名/wechat-official-backup.git

# 2. 复制技能文件到 OpenClaw
cp -r wechat-official-backup/skills/wechat-official ~/.openclaw/workspace/skills/
cp -r wechat-official-backup/wechat-official ~/.openclaw/workspace/

# 3. 完成
```

### 恢复到指定版本

```bash
# 1. 查看历史版本
git log --oneline

# 2. 回滚到指定版本
git checkout <commit-hash>

# 3. 复制文件
cp -r skills/wechat-official ~/.openclaw/workspace/skills/
cp -r wechat-official ~/.openclaw/workspace/
```

---

## 📊 版本记录

| 版本 | 日期 | 更新内容 |
|------|------|----------|
| v26.0 | 2026-03-19 | 学习范文《去客户现场调研》格式 |
| v25.0 | 2026-03-19 | 12 个方向自由选题 + 数据准确性审查 |
| v24.0 | 2026-03-19 | 学习已发表文章格式机制 |

详细变更见 `wechat-official/versions/CHANGELOG.md`

---

## 🛠️ 自动化备份脚本

创建 `backup.sh`：

```bash
#!/bin/bash

# 备份脚本
# 用法：./backup.sh "更新说明"

BACKUP_DIR="/root/.openclaw/workspace/github-backup/wechat-official-backup"
SKILL_SRC="/root/.openclaw/workspace/skills/wechat-official"
OFFICIAL_SRC="/root/.openclaw/workspace/wechat-official"

# 复制最新文件
cp "$SKILL_SRC/SKILL.md" "$BACKUP_DIR/skills/wechat-official/"
cp -r "$OFFICIAL_SRC/"* "$BACKUP_DIR/wechat-official/"

# Git 提交
cd "$BACKUP_DIR"
git add .
git commit -m "$1"
git push

echo "备份完成：$1"
```

使用：
```bash
chmod +x backup.sh
./backup.sh "更新到 v26.1 - 优化了 XXX"
```

---

## 📝 注意事项

1. **敏感信息**：不要上传 `.env` 文件（包含 AppSecret 等）
2. **大文件**：图片等二进制文件建议用 Git LFS 或单独存储
3. **备份频率**：每次重要更新后备份
4. **版本标签**：重要版本打 tag，如 `git tag v26.0 && git push --tags`

---

## 🔗 相关链接

- GitHub 仓库：https://github.com/你的用户名/wechat-official-backup
- OpenClaw 文档：https://docs.openclaw.ai

---

**维护者：** 你的用户名  
**最后更新：** 2026-03-19
