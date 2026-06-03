#!/bin/bash
# Claude Code 从飞书恢复备份
# 用法: bash restore-from-feishu.sh [backup_file]

set -e

FEISHU_FOLDER_TOKEN="EbAzfmOUYl41g6dSRSDc2Az9nlf"
RESTORE_DIR="/c/Users/binlo/.claude"

echo "=== Claude Code 飞书备份恢复工具 ==="
echo ""

# 如果没有指定备份文件，列出可用备份
if [ -z "$1" ]; then
    echo "正在查询飞书备份文件..."
    echo ""

    # 列出飞书备份
    lark-cli drive +search --query "claude-backup" --format json 2>/dev/null | python3 -c "
import json,sys
d=json.load(sys.stdin)
if d.get('ok'):
    results = d['data']['results']
    if not results:
        print('没有找到备份文件')
        sys.exit(1)
    print('可用的备份文件:')
    print()
    for i, r in enumerate(results, 1):
        meta = r['result_meta']
        title = r.get('title_display', r.get('title_highlighted','')).replace('<h>','').replace('</h>','')
        token = meta.get('token','')
        created = meta.get('create_time_iso','')[:10]
        print(f'{i}. {title}')
        print(f'   Token: {token}')
        print(f'   创建: {created}')
        print()
"

    echo "请指定要恢复的备份文件名，例如:"
    echo "  bash restore-from-feishu.sh claude-backup-2026-06-03_15-29-14.tar.gz"
    exit 0
fi

BACKUP_FILE="$1"
echo "准备恢复备份: $BACKUP_FILE"
echo ""

# 下载备份文件
echo "[1/3] 从飞书下载备份文件..."
DOWNLOAD_DIR="/c/Users/binlo/.claude/backups/restore"
mkdir -p "$DOWNLOAD_DIR"

# 搜索并下载文件
lark-cli drive +search --query "$BACKUP_FILE" --format json 2>/dev/null | python3 -c "
import json,sys,subprocess,os
d=json.load(sys.stdin)
if d.get('ok'):
    results = d['data']['results']
    for r in results:
        meta = r['result_meta']
        title = r.get('title_display', r.get('title_highlighted','')).replace('<h>','').replace('</h>','')
        if '$BACKUP_FILE' in title:
            token = meta.get('token','')
            print(f'找到文件: {title}')
            print(f'Token: {token}')
            # 下载文件
            result = subprocess.run(
                ['lark-cli', 'drive', '+download', '--file-token', token, '--output', '$DOWNLOAD_DIR/$BACKUP_FILE'],
                capture_output=True, text=True
            )
            if result.returncode == 0:
                print('下载成功')
            else:
                print(f'下载失败: {result.stderr}')
            break
"

# 解压备份
echo "[2/3] 解压备份文件..."
cd "$DOWNLOAD_DIR"
if [ -f "$BACKUP_FILE" ]; then
    tar -xzf "$BACKUP_FILE" 2>/dev/null || unzip -o "$BACKUP_FILE" 2>/dev/null

    # 找到解压后的目录
    RESTORE_FROM=$(ls -d */ 2>/dev/null | head -1)

    if [ -n "$RESTORE_FROM" ]; then
        echo "解压完成: $RESTORE_FROM"

        # 恢复文件
        echo "[3/3] 恢复配置文件..."

        # 恢复 CLAUDE.md
        if [ -f "$RESTORE_FROM/CLAUDE.md" ]; then
            cp "$RESTORE_FROM/CLAUDE.md" "$RESTORE_DIR/"
            echo "  ✅ CLAUDE.md"
        fi

        # 恢复 settings.json
        if [ -f "$RESTORE_FROM/settings.json" ]; then
            cp "$RESTORE_FROM/settings.json" "$RESTORE_DIR/"
            echo "  ✅ settings.json"
        fi

        # 恢复 history.jsonl
        if [ -f "$RESTORE_FROM/history.jsonl" ]; then
            cp "$RESTORE_FROM/history.jsonl" "$RESTORE_DIR/"
            echo "  ✅ history.jsonl"
        fi

        # 恢复 memory 目录
        if [ -d "$RESTORE_FROM/memory" ]; then
            mkdir -p "$RESTORE_DIR/projects/C--Users-binlo/memory"
            cp -r "$RESTORE_FROM/memory/"* "$RESTORE_DIR/projects/C--Users-binlo/memory/" 2>/dev/null
            echo "  ✅ memory/ 目录"
        fi

        # 恢复 sessions
        if [ -d "$RESTORE_FROM/sessions" ]; then
            mkdir -p "$RESTORE_DIR/sessions"
            cp "$RESTORE_FROM/sessions/"* "$RESTORE_DIR/sessions/" 2>/dev/null
            echo "  ✅ sessions/ 目录"
        fi

        echo ""
        echo "=== 恢复完成 ==="
        echo "请重启 Claude Code 以加载新配置"

        # 清理
        rm -rf "$DOWNLOAD_DIR"

    else
        echo "❌ 解压失败"
        exit 1
    fi
else
    echo "❌ 下载的文件不存在"
    exit 1
fi
