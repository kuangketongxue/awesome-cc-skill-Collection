# Awesome Claude Code 配置备份

> 个人 Claude Code 配置的完整备份，可用于快速恢复环境

---

## 📋 配置内容

### 核心配置
- `CLAUDE.md` - 全局配置（用户画像、沟通规则、工作原则）
- `settings.json` - 环境变量和插件配置（已脱敏）

### 记忆系统
- `projects/C--Users-binlo/memory/` - 所有记忆文件（60+个）
  - 用户特质与经验
  - 个人信息
  - 项目配置
  - 飞书同步数据

### 工具脚本
- `scripts/restore.sh` - 从 GitHub 恢复配置
- `scripts/restore-from-feishu.sh` - 从飞书恢复配置
- `scripts/backup-to-feishu.sh` - 自动备份到飞书

---

## 🚀 快速恢复

### 方法一：从 GitHub 恢复（推荐）

```bash
# 1. 克隆仓库
git clone https://github.com/kuangketongxue/awesome-cc-skill-Collection.git
cd awesome-cc-skill-Collection

# 2. 运行恢复脚本
bash scripts/restore.sh

# 3. 配置环境变量
cp claude-config/.env.example ~/.baoyu-skills/.env
# 编辑 .env 文件，填入你的 API 凭证
```

### 方法二：从飞书恢复

```bash
# 1. 查看可用备份
bash ~/.claude/restore-from-feishu.sh

# 2. 恢复指定备份
bash ~/.claude/restore-from-feishu.sh claude-backup-2026-06-03_15-29-14.tar.gz
```

### 方法三：手动恢复

```bash
# 1. 复制配置文件
cp claude-config/CLAUDE.md ~/.claude/
cp claude-config/settings.json ~/.claude/

# 2. 复制记忆文件
mkdir -p ~/.claude/projects/C--Users-binlo/memory
cp claude-config/projects/C--Users-binlo/memory/*.md ~/.claude/projects/C--Users-binlo/memory/

# 3. 复制项目配置
cp claude-config/projects/CLAUDE.md ~/.claude/projects/C--Users-binlo/

# 4. 重启 Claude Code
```

---

## 📦 已安装工具清单

### CLI 工具
- Claude Code v2.1.161
- GitHub CLI v2.93.0
- Lark CLI v1.0.46

### Skills（373个）
- 飞书 Skills（26个）
- Firecrawl Skills（12个）
- Baoyu Skills（23个）
- OpenCLI Skills（5个）
- 其他 Skills（307个）

### 搜索工具
- Firecrawl Search（替代 WebSearch）
- Zhihu Search（知乎站内搜索）
- OpenCLI（浏览器自动化）

### 内容发布
- baoyu-post-to-wechat（微信公众号）
- baoyu-post-to-weibo（微博）
- baoyu-post-to-x（X/Twitter）

---

## 🔧 工具安装指南

### 1. 飞书 CLI

```bash
# 安装
npm install -g @larksuite/cli

# 安装 Skills
npx skills add larksuite/cli -y -g

# 配置（需要交互式登录）
lark-cli config init
lark-cli auth login
```

### 2. GitHub CLI

```bash
# 安装（Windows）
winget install GitHub.cli

# 登录
gh auth login
```

### 3. 知乎搜索

```bash
# 设置环境变量
export ZHIHU_ACCESS_SECRET="你的知乎Access Secret"

# 或添加到 ~/.bashrc
echo 'export ZHIHU_ACCESS_SECRET="你的知乎Access Secret"' >> ~/.bashrc
```

### 4. 微信公众号

```bash
# 配置 API 凭证
mkdir -p ~/.baoyu-skills
cat > ~/.baoyu-skills/.env << 'EOF'
WECHAT_APP_ID=你的AppID
WECHAT_APP_SECRET=你的AppSecret
EOF

# 配置 EXTEND.md
cat > ~/.baoyu-skills/baoyu-post-to-wechat/EXTEND.md << 'EOF'
default_theme: default
default_publish_method: api
default_author: 你的作者名
need_open_comment: 1
only_fans_can_comment: 0
EOF
```

---

## 📁 目录结构

```
awesome-cc-config/
├── README.md                          # 本文件
├── .gitignore                         # 忽略敏感文件
├── claude-config/                     # Claude Code 配置
│   ├── CLAUDE.md                      # 全局配置
│   ├── settings.json                  # 环境变量（已脱敏）
│   ├── .env.example                   # 凭证模板
│   └── projects/
│       ├── CLAUDE.md                  # 项目配置
│       └── C--Users-binlo/
│           └── memory/                # 记忆文件（60+个）
├── scripts/                           # 工具脚本
│   ├── restore.sh                     # 从 GitHub 恢复
│   ├── restore-from-feishu.sh        # 从飞书恢复
│   └── backup-to-feishu.sh           # 备份到飞书
├── docs/                              # 文档
│   └── DIRECTORY.md                   # 目录说明
└── examples/                          # 示例
    └── .env.example                   # 环境变量模板
```

---

## 🔄 自动备份

已配置每24小时自动备份到飞书：

- **频率**：每天凌晨3:00
- **位置**：飞书云盘 `Claude-Code-Backups`
- **保留**：最新10个备份
- **内容**：CLAUDE.md、settings.json、memory/、sessions/

---

## 🔒 隐私说明

本仓库已移除所有敏感信息：

- ✅ API Token 已替换为占位符
- ✅ .env 文件未提交（仅提供 .env.example）
- ✅ 会话记录未提交（.jsonl 文件已忽略）
- ✅ 个人信息已脱敏

**使用前需要配置的凭证**：
- `ANTHROPIC_AUTH_TOKEN` - Anthropic API Token
- `ZHIHU_ACCESS_SECRET` - 知乎 API Key
- `WECHAT_APP_ID` - 微信公众号 AppID
- `WECHAT_APP_SECRET` - 微信公众号 AppSecret

---

## 📝 许可证

MIT License

---

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

---

**最后更新**：2026-06-03
