#!/bin/bash
# Claude Code 完整备份到飞书云盘
# 备份所有重要内容，保留最近10个备份

set -e

BACKUP_DIR="/c/Users/binlo/.claude/backups/feishu"
CLAUDE_DIR="/c/Users/binlo/.claude"
FEISHU_FOLDER_TOKEN="EbAzfmOUYl41g6dSRSDc2Az9nlf"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_NAME="claude-backup-$DATE"
KEEP_COUNT=10

# 创建本地备份目录
mkdir -p "$BACKUP_DIR"

echo "=== Claude Code 完整备份 ==="
echo "时间: $DATE"
echo ""

# === 第1步：创建备份目录结构 ===
echo "[1/4] 创建备份目录结构..."
mkdir -p "$BACKUP_DIR/$BACKUP_NAME"
cd "$BACKUP_DIR/$BACKUP_NAME"

# === 第2步：备份所有内容 ===
echo "[2/4] 备份所有内容..."

# 1. 核心配置文件
echo "  - 备份核心配置..."
cp "$CLAUDE_DIR/CLAUDE.md" . 2>/dev/null || true
cp "$CLAUDE_DIR/settings.json" . 2>/dev/null || true
cp "$CLAUDE_DIR/history.jsonl" . 2>/dev/null || true

# 2. 项目目录（包含所有记忆文件）
echo "  - 备份项目目录..."
cp -r "$CLAUDE_DIR/projects" . 2>/dev/null || true

# 3. 会话记录
echo "  - 备份会话记录..."
cp -r "$CLAUDE_DIR/sessions" . 2>/dev/null || true

# 4. Skills 配置
echo "  - 备份 Skills 配置..."
cp -r "$CLAUDE_DIR/skills" . 2>/dev/null || true

# 5. 插件配置
echo "  - 备份插件配置..."
cp -r "$CLAUDE_DIR/plugins" . 2>/dev/null || true

# 6. 备份脚本本身
echo "  - 备份脚本..."
cp "$CLAUDE_DIR/backup-to-feishu.sh" . 2>/dev/null || true
cp "$CLAUDE_DIR/restore-from-feishu.sh" . 2>/dev/null || true

# 7. 其他重要文件
echo "  - 备份其他文件..."
cp "$CLAUDE_DIR/.last-cleanup" . 2>/dev/null || true

# 统计备份内容
echo ""
echo "  备份内容统计:"
echo "    - CLAUDE.md: $(wc -c < CLAUDE.md 2>/dev/null || echo 0) bytes"
echo "    - settings.json: $(wc -c < settings.json 2>/dev/null || echo 0) bytes"
echo "    - projects/: $(find projects -type f 2>/dev/null | wc -l) files"
echo "    - sessions/: $(find sessions -type f 2>/dev/null | wc -l) files"
echo "    - skills/: $(find skills -type f 2>/dev/null | wc -l) files"
echo "    - plugins/: $(find plugins -type f 2>/dev/null | wc -l) files"

# === 第3步：压缩 ===
echo ""
echo "[3/4] 压缩备份..."
cd "$BACKUP_DIR"
tar -czf "$BACKUP_NAME.tar.gz" "$BACKUP_NAME" 2>/dev/null
BACKUP_SIZE=$(du -h "$BACKUP_NAME.tar.gz" | cut -f1)
rm -rf "$BACKUP_NAME"
echo "  -> $BACKUP_NAME.tar.gz ($BACKUP_SIZE)"

# === 第4步：上传到飞书 ===
echo ""
echo "[4/4] 上传到飞书..."
cd "$BACKUP_DIR"
UPLOAD_RESULT=$(lark-cli drive +upload \
  --file "./$BACKUP_NAME.tar.gz" \
  --folder-token "$FEISHU_FOLDER_TOKEN" \
  --format json 2>&1)

if echo "$UPLOAD_RESULT" | grep -q '"ok":true'; then
  echo "  -> 上传成功!"
else
  echo "  -> 上传失败: $UPLOAD_RESULT"
  exit 1
fi

# === 第5步：清理旧备份 ===
echo ""
echo "[5/5] 清理旧备份 (保留 $KEEP_COUNT 个)..."

# 清理本地旧备份
cd "$BACKUP_DIR"
LOCAL_FILES=$(ls -t claude-backup-*.tar.gz 2>/dev/null | wc -l)
if [ "$LOCAL_FILES" -gt "$KEEP_COUNT" ]; then
  DELETE_COUNT=$((LOCAL_FILES - KEEP_COUNT))
  ls -t claude-backup-*.tar.gz | tail -n "$DELETE_COUNT" | xargs -r rm -f
  echo "  -> 本地删除 $DELETE_COUNT 个旧备份"
fi
LOCAL_REMAINING=$(ls claude-backup-*.tar.gz 2>/dev/null | wc -l)
echo "  -> 本地保留 $LOCAL_REMAINING 个备份"

# 清理飞书旧备份
FEISHU_FILES=$(lark-cli drive +search --query "claude-backup" --folder-token "$FEISHU_FOLDER_TOKEN" --format json 2>&1)
FILE_COUNT=$(echo "$FEISHU_FILES" | grep -c '"file_token"' || echo "0")

if [ "$FILE_COUNT" -gt "$KEEP_COUNT" ]; then
  DELETE_COUNT=$((FILE_COUNT - KEEP_COUNT))
  echo "  -> 飞书删除 $DELETE_COUNT 个旧备份"
  echo "$FEISHU_FILES" | grep '"file_token"' | tail -n "$DELETE_COUNT" | while read -r line; do
    TOKEN=$(echo "$line" | grep -o '"file_token":"[^"]*"' | cut -d'"' -f4)
    if [ -n "$TOKEN" ]; then
      lark-cli drive +delete --file-token "$TOKEN" --type file --format json 2>/dev/null || true
    fi
  done
fi

echo ""
echo "=== 备份完成 ==="
echo "本地: $BACKUP_DIR/$BACKUP_NAME.tar.gz"
echo "飞书: https://my.feishu.cn/drive/folder/$FEISHU_FOLDER_TOKEN"
echo "大小: $BACKUP_SIZE"
echo "保留: $KEEP_COUNT 个备份"
