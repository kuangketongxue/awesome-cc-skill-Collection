#!/bin/bash
# Claude Code 从飞书恢复备份
# 用法:
#   bash restore-from-feishu.sh              # 列出所有可用备份
#   bash restore-from-feishu.sh latest       # 恢复最新备份
#   bash restore-from-feishu.sh local        # 从本地最新备份恢复（无需下载）
#   bash restore-from-feishu.sh <文件名>     # 恢复指定备份

set -e

FEISHU_FOLDER_TOKEN="EbAzfmOUYl41g6dSRSDc2Az9nlf"
RESTORE_DIR="/c/Users/binlo/.claude"
BACKUP_DIR="$RESTORE_DIR/backups/feishu"
MANIFEST="$BACKUP_DIR/backup-manifest.json"

echo "=== Claude Code 飞书备份恢复工具 ==="
echo ""

# 列出所有可用备份
if [ -z "$1" ]; then
    echo "正在查询备份..."
    echo ""

    # 先检查本地 manifest
    if [ -f "$MANIFEST" ]; then
        echo "📋 本地备份清单:"
        python3 -c "
import json
with open('$MANIFEST', 'r', encoding='utf-8') as f:
    m = json.load(f)
for i, b in enumerate(m.get('backups', []), 1):
    print(f\"  {i}. {b['name']}.tar.gz  ({b['size']})\")
    print(f\"     飞书: {b['feishu_url']}\")
    print(f\"     时间: {b['created'][:19]}\")
    print()
"
    fi

    # 检查本地备份文件
    echo "📁 本地备份文件:"
    ls -lh "$BACKUP_DIR"/claude-backup-*.tar.gz 2>/dev/null | awk '{print "  " $NF " (" $5 ")"}' || echo "  无本地备份"
    echo ""

    # 检查飞书备份（使用 --folder-tokens 复数参数）
    echo "☁️  飞书备份文件:"
    lark-cli drive +search --query "claude-backup" --folder-tokens "$FEISHU_FOLDER_TOKEN" --format json 2>/dev/null | python3 -c "
import json,sys
d=json.load(sys.stdin)
if d.get('ok'):
    results = d['data']['results']
    if not results:
        print('  没有找到备份文件')
    else:
        for i, r in enumerate(results, 1):
            meta = r['result_meta']
            title = r.get('title_display', r.get('title_highlighted','')).replace('<h>','').replace('</h>','')
            token = meta.get('token', meta.get('file_token',''))
            created = meta.get('create_time_iso','')[:10]
            print(f'  {i}. {title}')
            print(f'     Token: {token}')
            print(f'     创建: {created}')
" || echo "  无法查询飞书"
    echo ""

    echo "使用方法:"
    echo "  bash restore-from-feishu.sh latest       # 恢复最新备份"
    echo "  bash restore-from-feishu.sh local        # 从本地最新备份恢复"
    echo "  bash restore-from-feishu.sh <文件名>     # 恢复指定备份"
    exit 0
fi

# 确定要恢复的备份
RESTORE_MODE="$1"
DOWNLOAD_DIR="$BACKUP_DIR/restore"
mkdir -p "$DOWNLOAD_DIR"

if [ "$RESTORE_MODE" = "latest" ]; then
    echo "🔍 查找最新备份..."

    # 优先从本地恢复
    LATEST_LOCAL=$(ls -t "$BACKUP_DIR"/claude-backup-*.tar.gz 2>/dev/null | head -1)
    if [ -n "$LATEST_LOCAL" ]; then
        echo "  找到本地最新备份: $(basename $LATEST_LOCAL)"
        RESTORE_FROM_ARCHIVE="$LATEST_LOCAL"
    else
        # 从飞书下载最新备份（使用 --folder-tokens）
        echo "  本地无备份，从飞书下载最新备份..."
        LATEST_REMOTE=$(lark-cli drive +search --query "claude-backup" --folder-tokens "$FEISHU_FOLDER_TOKEN" --format json 2>/dev/null | python3 -c "
import json,sys
d=json.load(sys.stdin)
if d.get('ok'):
    results = d['data']['results']
    if results:
        results.sort(key=lambda r: r.get('result_meta',{}).get('create_time_iso',''), reverse=True)
        r = results[0]
        meta = r['result_meta']
        token = meta.get('token', meta.get('file_token',''))
        title = r.get('title_display', r.get('title_highlighted','')).replace('<h>','').replace('</h>','')
        print(f'{token}|{title}')
" 2>/dev/null)

        if [ -z "$LATEST_REMOTE" ]; then
            echo "  ❌ 没有找到任何备份"
            exit 1
        fi

        FILE_TOKEN=$(echo "$LATEST_REMOTE" | cut -d'|' -f1)
        FILE_NAME=$(echo "$LATEST_REMOTE" | cut -d'|' -f2)
        echo "  找到飞书最新备份: $FILE_NAME"

        lark-cli drive +download --file-token "$FILE_TOKEN" --output "$DOWNLOAD_DIR/$FILE_NAME" 2>/dev/null
        if [ ! -f "$DOWNLOAD_DIR/$FILE_NAME" ]; then
            echo "  ❌ 下载失败"
            exit 1
        fi
        RESTORE_FROM_ARCHIVE="$DOWNLOAD_DIR/$FILE_NAME"
    fi

elif [ "$RESTORE_MODE" = "local" ]; then
    echo "🔍 从本地最新备份恢复..."
    LATEST_LOCAL=$(ls -t "$BACKUP_DIR"/claude-backup-*.tar.gz 2>/dev/null | head -1)
    if [ -z "$LATEST_LOCAL" ]; then
        echo "  ❌ 没有本地备份"
        exit 1
    fi
    echo "  找到: $(basename $LATEST_LOCAL)"
    RESTORE_FROM_ARCHIVE="$LATEST_LOCAL"

else
    BACKUP_FILE="$RESTORE_MODE"
    echo "🔍 查找备份: $BACKUP_FILE"

    if [ -f "$BACKUP_DIR/$BACKUP_FILE" ]; then
        echo "  找到本地文件: $BACKUP_DIR/$BACKUP_FILE"
        RESTORE_FROM_ARCHIVE="$BACKUP_DIR/$BACKUP_FILE"
    else
        echo "  本地未找到，从飞书下载..."
        lark-cli drive +search --query "$BACKUP_FILE" --folder-tokens "$FEISHU_FOLDER_TOKEN" --format json 2>/dev/null | python3 -c "
import json,sys,subprocess
d=json.load(sys.stdin)
if d.get('ok'):
    results = d['data']['results']
    for r in results:
        meta = r['result_meta']
        token = meta.get('token', meta.get('file_token',''))
        title = r.get('title_display','').replace('<h>','').replace('</h>','')
        if '$BACKUP_FILE' in title:
            result = subprocess.run(
                ['lark-cli', 'drive', '+download', '--file-token', token, '--output', '$DOWNLOAD_DIR/$BACKUP_FILE'],
                capture_output=True, text=True
            )
            if result.returncode == 0:
                print(f'下载成功: $BACKUP_FILE')
            else:
                print(f'下载失败: {result.stderr}')
            break
"
        RESTORE_FROM_ARCHIVE="$DOWNLOAD_DIR/$BACKUP_FILE"
    fi
fi

# 解压并恢复
echo ""
echo "📦 解压备份..."
cd "$DOWNLOAD_DIR" 2>/dev/null || cd "$(dirname $RESTORE_FROM_ARCHIVE)"
ARCHIVE_DIR=$(dirname "$RESTORE_FROM_ARCHIVE")
cd "$ARCHIVE_DIR"

tar -xzf "$RESTORE_FROM_ARCHIVE" 2>/dev/null || unzip -o "$RESTORE_FROM_ARCHIVE" 2>/dev/null

RESTORE_FROM="."

# tar.gz结构：.claude/ + Desktop/ + .learnings/
# 检测.claude前缀
if [ -d ".claude" ]; then
    RC=".claude"
    echo "检测到 .claude/ 前缀结构"
else
    RC="."
fi

echo ""
echo "📥 恢复文件..."

# 恢复配置文件
for f in CLAUDE.md settings.json history.jsonl; do
    if [ -f "$RC/$f" ]; then
        cp "$RC/$f" "$RESTORE_DIR/"
        echo "  ✅ $f"
    fi
done

# 恢复 projects（含memory）
if [ -d "$RC/projects" ]; then
    mkdir -p "$RESTORE_DIR/projects"
    cp -r "$RC/projects/"* "$RESTORE_DIR/projects/" 2>/dev/null
    echo "  ✅ projects/（含memory）"
fi

# 恢复 sessions/skills/plugins
for d in sessions skills plugins; do
    if [ -d "$RC/$d" ]; then
        mkdir -p "$RESTORE_DIR/$d"
        cp -r "$RC/$d/"* "$RESTORE_DIR/$d/" 2>/dev/null
        echo "  ✅ $d/"
    fi
done

# 恢复备份脚本
for f in backup-to-feishu.sh restore-from-feishu.sh; do
    if [ -f "$RC/$f" ]; then
        cp "$RC/$f" "$RESTORE_DIR/"
        echo "  ✅ $f"
    fi
done

# 恢复 .learnings
LEARNINGS_SRC=""
if [ -d "$RESTORE_FROM/.learnings" ]; then
    LEARNINGS_SRC="$RESTORE_FROM/.learnings"
elif [ -d "$RC/.learnings" ]; then
    LEARNINGS_SRC="$RC/.learnings"
fi
if [ -n "$LEARNINGS_SRC" ]; then
    mkdir -p "/c/Users/binlo/.learnings"
    cp -r "$LEARNINGS_SRC/"* "/c/Users/binlo/.learnings/" 2>/dev/null
    echo "  ✅ .learnings/"
fi

# 恢复 Desktop/wiki
if [ -d "$RESTORE_FROM/Desktop" ]; then
    echo ""
    echo "📚 恢复 Desktop..."
    mkdir -p "/c/Users/binlo/Desktop/wiki"
    for d in topics raw 前哨战 feishu-bases; do
        if [ -d "$RESTORE_FROM/Desktop/wiki/$d" ]; then
            cp -r "$RESTORE_FROM/Desktop/wiki/$d" "/c/Users/binlo/Desktop/wiki/" 2>/dev/null
            echo "  ✅ wiki/$d"
        fi
    done
    for f in SCHEMA.md README.md; do
        if [ -f "$RESTORE_FROM/Desktop/wiki/$f" ]; then
            cp "$RESTORE_FROM/Desktop/wiki/$f" "/c/Users/binlo/Desktop/wiki/" 2>/dev/null
            echo "  ✅ wiki/$f"
        fi
    done
    if [ -f "$RESTORE_FROM/Desktop/RECOVERY-GUIDE.md" ]; then
        cp "$RESTORE_FROM/Desktop/RECOVERY-GUIDE.md" "/c/Users/binlo/Desktop/" 2>/dev/null
        echo "  ✅ RECOVERY-GUIDE.md"
    fi
fi

echo ""
echo "=== 恢复完成 ==="
echo "请重启 Claude Code 以加载新配置"
echo ""
echo "验证清单:"
echo "  1. ls ~/.claude/CLAUDE.md"
echo "  2. ls ~/.claude/settings.json"
echo "  3. ls ~/.claude/projects/C--Users-binlo/memory/MEMORY.md"
echo "  4. ls ~/.learnings/LEARNINGS.md"
echo "  5. ls ~/Desktop/wiki/topics/index.md"

# 清理
rm -rf "$DOWNLOAD_DIR"
