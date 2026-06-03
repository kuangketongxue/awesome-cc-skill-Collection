#!/bin/bash
# Claude Code 配置恢复脚本
# 从 GitHub 仓库恢复所有配置

set -e

echo "=== Claude Code 配置恢复工具 ==="
echo ""

# 检查是否在项目目录中
if [ ! -f "claude-config/CLAUDE.md" ]; then
    echo "❌ 请在项目根目录运行此脚本"
    echo "   cd awesome-cc-config"
    echo "   bash scripts/restore.sh"
    exit 1
fi

CLAUDE_DIR="$HOME/.claude"
PROJECT_DIR="$CLAUDE_DIR/projects/C--Users-binlo"

echo "目标目录: $CLAUDE_DIR"
echo ""

# === 第1步：备份现有配置 ===
echo "[1/5] 备份现有配置..."
if [ -d "$CLAUDE_DIR" ]; then
    BACKUP_NAME="claude-backup-$(date +%Y%m%d_%H%M%S)"
    cp -r "$CLAUDE_DIR" "$HOME/$BACKUP_NAME"
    echo "  ✅ 现有配置已备份到: ~/$BACKUP_NAME"
fi

# === 第2步：创建目录结构 ===
echo ""
echo "[2/5] 创建目录结构..."
mkdir -p "$CLAUDE_DIR"
mkdir -p "$PROJECT_DIR/memory"
echo "  ✅ 目录结构已创建"

# === 第3步：复制核心配置 ===
echo ""
echo "[3/5] 复制核心配置..."
cp claude-config/CLAUDE.md "$CLAUDE_DIR/"
cp claude-config/settings.json "$CLAUDE_DIR/"
echo "  ✅ CLAUDE.md"
echo "  ✅ settings.json"

# === 第4步：复制记忆文件 ===
echo ""
echo "[4/5] 复制记忆文件..."
cp claude-config/projects/C--Users-binlo/memory/*.md "$PROJECT_DIR/memory/"
MEMORY_COUNT=$(ls "$PROJECT_DIR/memory/"*.md 2>/dev/null | wc -l)
echo "  ✅ 已复制 $MEMORY_COUNT 个记忆文件"

# === 第5步：复制项目配置 ===
echo ""
echo "[5/5] 复制项目配置..."
cp claude-config/projects/CLAUDE.md "$PROJECT_DIR/"
echo "  ✅ 项目 CLAUDE.md"

# === 完成 ===
echo ""
echo "=== 恢复完成 ==="
echo ""
echo "已恢复的文件："
echo "  - ~/.claude/CLAUDE.md"
echo "  - ~/.claude/settings.json"
echo "  - ~/.claude/projects/C--Users-binlo/CLAUDE.md"
echo "  - ~/.claude/projects/C--Users-binlo/memory/*.md"
echo ""
echo "下一步："
echo "  1. 重启 Claude Code"
echo "  2. 运行 bash scripts/install-tools.sh 安装工具"
echo "  3. 配置飞书 CLI、知乎搜索等"
echo ""
