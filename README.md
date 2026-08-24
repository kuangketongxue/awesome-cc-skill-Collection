# Awesome Claude Code 配置备份

<p align="center">
  <a href="https://github.com/kuangketongxue/awesome-cc-skill-Collection/releases"><img src="https://img.shields.io/github/v/release/kuangketongxue/awesome-cc-skill-Collection?label=release&color=blue" alt="release"></a>
  <a href="https://github.com/kuangketongxue/awesome-cc-skill-Collection/stargazers"><img src="https://img.shields.io/github/stars/kuangketongxue/awesome-cc-skill-Collection?style=flat&logo=github&color=yellow" alt="stars"></a>
  <a href="https://github.com/kuangketongxue/awesome-cc-skill-Collection/forks"><img src="https://img.shields.io/github/forks/kuangketongxue/awesome-cc-skill-Collection?style=flat&logo=github" alt="forks"></a>
  <a href="https://github.com/kuangketongxue/awesome-cc-skill-Collection/issues"><img src="https://img.shields.io/github/issues/kuangketongxue/awesome-cc-skill-Collection?style=flat&logo=github" alt="issues"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-green" alt="license"></a>
</p>

<p align="center"><em>Claude Code config & skills collection</em></p>


> Claude Code 配置的 GitHub 备份，用于跨设备恢复和配置分享

---

## 备份策略

| 备份方式 | 用途 | 频率 | 位置 |
|---------|------|------|------|
| **飞书tar.gz** | 主备份（完整恢复） | 每天12:00 | 飞书云盘 |
| **GitHub repo** | 配置分享+跨设备同步 | 手动 | github.com |
| **本地tar.gz** | 临时备份 | 每次手动 | ~/.claude/backups/ |

**恢复优先级**：飞书 > 本地 > GitHub

---

## 快速恢复

### 从飞书恢复（推荐）

```bash
bash ~/.claude/restore-from-feishu.sh latest
```

### 从 GitHub 恢复

```bash
git clone https://github.com/kuangketongxue/awesome-cc-skill-Collection.git
cd awesome-cc-skill-Collection
bash scripts/restore.sh
```

### 手动恢复

```bash
cp claude-config/CLAUDE.md ~/.claude/
cp claude-config/settings.json ~/.claude/
mkdir -p ~/.claude/projects/C--Users-binlo/memory
cp claude-config/projects/C--Users-binlo/memory/*.md ~/.claude/projects/C--Users-binlo/memory/
```

---

## 目录结构

```
awesome-cc-config/
├── claude-config/
│   ├── CLAUDE.md              # 全局配置（用户画像+沟通规则）
│   ├── settings.json          # 环境变量+插件（已脱敏）
│   ├── .env.example           # 凭证模板
│   └── projects/
│       ├── CLAUDE.md          # 项目级配置
│       └── C--Users-binlo/
│           └── memory/        # 19个记忆文件
├── scripts/
│   ├── restore.sh             # 从GitHub恢复
│   ├── backup-to-feishu.sh    # 备份到飞书
│   └── restore-from-feishu.sh # 从飞书恢复
└── README.md
```

---

## 使用前配置

复制 `.env.example` 为 `.env`，填入你的凭证：

```bash
cp claude-config/.env.example claude-config/.env
# 编辑 .env 填入以下凭证
```

需要配置：
- `ANTHROPIC_AUTH_TOKEN` — Anthropic API Token
- `ZHIHU_ACCESS_SECRET` — 知乎 API Key
- `WECHAT_APP_ID` — 微信公众号 AppID
- `WECHAT_APP_SECRET` — 微信公众号 AppSecret

---

## 隐私

- ✅ settings.json 已脱敏（API Key 替换为占位符）
- ✅ .env 未提交（仅 .env.example）
- ✅ 会话记录（*.jsonl）未提交
- ✅ 大文件（node_modules、.git）已排除
