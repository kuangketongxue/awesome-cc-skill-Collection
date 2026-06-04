#!/bin/bash
# Claude Code 完整备份到飞书云盘
# 简化版：单次tar打包，避免合并导致卡死

set -e

BACKUP_DIR="/c/Users/binlo/.claude/backups/feishu"
FEISHU_FOLDER_TOKEN="EbAzfmOUYl41g6dSRSDc2Az9nlf"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_NAME="claude-backup-$DATE"
KEEP_COUNT=10
MANIFEST="$BACKUP_DIR/backup-manifest.json"

mkdir -p "$BACKUP_DIR"

echo "=== Claude Code 完整备份 ==="
echo "时间: $DATE"

# === 第1步：打包 ===
echo "[1/5] 打包..."

# 用绝对路径直接打包，不做复制/合并
tar -czf "$BACKUP_DIR/$BACKUP_NAME.tar.gz" \
  -C "/c/Users/binlo" \
  --exclude='.claude/backups' \
  --exclude='.claude/.git' \
  --exclude='node_modules' \
  .claude/CLAUDE.md \
  .claude/settings.json \
  .claude/history.jsonl \
  .claude/projects/ \
  .claude/sessions/ \
  .claude/skills/ \
  .claude/plugins/ \
  .claude/backup-to-feishu.sh \
  .claude/restore-from-feishu.sh \
  .learnings/ \
  Desktop/wiki/topics/ \
  Desktop/wiki/raw/ \
  Desktop/wiki/前哨战/ \
  Desktop/wiki/feishu-bases/ \
  Desktop/wiki/SCHEMA.md \
  Desktop/wiki/README.md \
  Desktop/RECOVERY-GUIDE.md \
  2>/dev/null

BACKUP_SIZE=$(du -h "$BACKUP_DIR/$BACKUP_NAME.tar.gz" | cut -f1)
FILE_COUNT=$(tar -tzf "$BACKUP_DIR/$BACKUP_NAME.tar.gz" 2>/dev/null | wc -l)
echo "  -> $BACKUP_NAME.tar.gz ($BACKUP_SIZE, $FILE_COUNT files)"

# === 第2步：上传 ===
echo ""
echo "[2/5] 上传到飞书..."
cd "$BACKUP_DIR"
UPLOAD_RESULT=$(lark-cli drive +upload \
  --file "./$BACKUP_NAME.tar.gz" \
  --folder-token "$FEISHU_FOLDER_TOKEN" \
  --format json 2>&1)

if echo "$UPLOAD_RESULT" | grep -qE '"ok":\s*true'; then
  FILE_TOKEN=$(echo "$UPLOAD_RESULT" | python3 -c "import json,sys; d=json.load(sys.stdin); print(d.get('data',{}).get('file_token',''))" 2>/dev/null || echo "")
  FEISHU_URL="https://my.feishu.cn/file/$FILE_TOKEN"
  echo "  -> 成功: $FEISHU_URL"
else
  echo "  -> 失败"
  FEISHU_URL=""
  FILE_TOKEN=""
fi

# === 第3步：清理本地 ===
echo ""
echo "[3/5] 清理本地..."
cd "$BACKUP_DIR"
LOCAL_COUNT=$(ls -t claude-backup-*.tar.gz 2>/dev/null | wc -l)
if [ "$LOCAL_COUNT" -gt "$KEEP_COUNT" ]; then
  DELETE_COUNT=$((LOCAL_COUNT - KEEP_COUNT))
  ls -t claude-backup-*.tar.gz | tail -n "$DELETE_COUNT" | xargs -r rm -f
  echo "  -> 删除 $DELETE_COUNT 个"
fi
echo "  -> 保留 $(ls claude-backup-*.tar.gz 2>/dev/null | wc -l) 个"

# === 第4步：清理飞书 ===
echo ""
echo "[4/5] 清理飞书..."
FEISHU_RESULT=$(lark-cli drive +search --query "claude-backup" --folder-tokens "$FEISHU_FOLDER_TOKEN" --format json 2>&1)
FILE_COUNT=$(echo "$FEISHU_RESULT" | python3 -c "
import json,sys
try:
    d=json.load(sys.stdin)
    print(len(d['data']['results']) if d.get('ok') else 0)
except: print(0)
" 2>/dev/null)
if [ "$FILE_COUNT" -gt "$KEEP_COUNT" ]; then
  echo "$FEISHU_RESULT" | python3 -c "
import json,sys,subprocess
d=json.load(sys.stdin)
if d.get('ok'):
    results = d['data']['results']
    results.sort(key=lambda r: r.get('result_meta',{}).get('create_time_iso',''), reverse=True)
    for r in results[$KEEP_COUNT:]:
        token = r['result_meta'].get('file_token', r['result_meta'].get('token',''))
        if token:
            subprocess.run(['lark-cli','drive','+delete','--file-token',token,'--type','file','--yes','--format','json'], capture_output=True)
" 2>/dev/null
  echo "  -> 已清理"
else
  echo "  -> 无需清理 ($FILE_COUNT <= $KEEP_COUNT)"
fi

# === 第5步：更新 manifest ===
echo ""
echo "[5/5] 更新清单..."
python3 -c "
import json, os, datetime
m_path = '$MANIFEST'
m = {'backups': [], 'folder_url': 'https://my.feishu.cn/drive/folder/$FEISHU_FOLDER_TOKEN', 'last_backup': ''}
if os.path.exists(m_path):
    with open(m_path, 'r', encoding='utf-8') as f: m = json.load(f)
names = [b['name'] for b in m['backups']]
if '$BACKUP_NAME' not in names:
    m['backups'].insert(0, {'name':'$BACKUP_NAME','size':'$BACKUP_SIZE','feishu_url':'$FEISHU_URL','file_token':'$FILE_TOKEN','created':datetime.datetime.now().isoformat()})
m['backups'] = m['backups'][:$KEEP_COUNT]
m['last_backup'] = '$BACKUP_NAME'
with open(m_path, 'w', encoding='utf-8') as f: json.dump(m, f, indent=2, ensure_ascii=False)
print(f'  -> {len(m[\"backups\"])} 个记录')
"

echo ""
echo "=== 完成 ==="
echo "$BACKUP_SIZE | $FILE_COUNT files | $FEISHU_URL"
