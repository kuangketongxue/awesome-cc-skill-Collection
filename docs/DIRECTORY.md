# 目录结构说明

> 详细的目录结构和文件说明

## 项目结构

```
awesome-cc-config/
├── README.md                          # 项目说明
├── .gitignore                         # 忽略规则
├── claude-config/                     # Claude Code 配置
│   ├── CLAUDE.md                      # 全局配置（核心）
│   ├── settings.json                  # 环境变量（已脱敏）
│   ├── .env.example                   # 凭证模板
│   └── projects/
│       ├── CLAUDE.md                  # 项目配置
│       └── C--Users-binlo/
│           └── memory/                # 记忆文件
├── scripts/                           # 工具脚本
│   ├── restore.sh                     # 从 GitHub 恢复
│   ├── restore-from-feishu.sh        # 从飞书恢复
│   └── backup-to-feishu.sh           # 备份到飞书
└── docs/                              # 文档
    └── DIRECTORY.md                   # 本文件
```

## 文件说明

### 核心配置
- **CLAUDE.md** - 全局配置，包含用户画像、沟通规则、工作原则
- **settings.json** - 环境变量和插件配置（已脱敏）

### 记忆文件
- **memory/** - 所有记忆文件，包含：
  - 用户特质与经验
  - 个人信息
  - 项目配置
  - 飞书同步数据

### 工具脚本
- **restore.sh** - 从 GitHub 仓库恢复配置
- **restore-from-feishu.sh** - 从飞书云盘恢复配置
- **backup-to-feishu.sh** - 自动备份到飞书云盘

## 工具安装指南

### 飞书 CLI

```bash
# 安装
npm install -g @larksuite/cli

# 安装 Skills
npx skills add larksuite/cli -y -g

# 配置
lark-cli config init
lark-cli auth login
```

### GitHub CLI

```bash
# 安装（Windows）
winget install GitHub.cli

# 登录
gh auth login
```

### 知乎搜索

```bash
# 设置环境变量
export ZHIHU_ACCESS_SECRET="你的知乎Access Secret"
```

### 微信公众号

```bash
# 配置 API 凭证
mkdir -p ~/.baoyu-skills
cat > ~/.baoyu-skills/.env << 'EOF'
WECHAT_APP_ID=你的AppID
WECHAT_APP_SECRET=你的AppSecret
EOF
```
