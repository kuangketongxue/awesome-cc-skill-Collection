# 项目级配置 — C:\Users\binlo

> 项目特定的规则和配置

---

## 项目概述

这是用户的主目录项目，包含：
- 个人配置和记忆系统
- 小红书运营项目
- 各种工具和脚本

---

## 小红书项目

### 项目路径
`~/Desktop/小红书/`

### 自动化流程
```
6源采集 → AI筛选 → 图卡+文案 → 小红书发布
```

### 数据源
1. aihot精选API（REST+浏览器UA）
2. 橘鸦Juya（知乎搜索）
3. 数字生命卡兹克（jintiankansha.me）
4. 夕小瑶科技说（RSS）
5. 歸藏AI工具箱（知乎搜索）
6. GitHub Trending（HTML爬取）

### AI筛选
- API：LongCat-2.0-Preview（api.longcat.chat/anthropic）
- 格式：Anthropic messages

### 图卡生成
- 尺寸：1080×1440
- 风格：暗黑赛博风

---

## 飞书集成

### 已安装
- 飞书 CLI：v1.0.46
- 飞书 Skills：26个
- 每日备份：凌晨3点

### 备份位置
- 飞书文件夹：`Claude-Code-Backups`
- 本地备份：`~/.claude/backups/feishu/`

---

## 工具链

### 已安装 Skills
- 飞书（26个）
- Firecrawl（14个）
- OpenCLI（6个）
- Baoyu（23个）
- 其他（5个）

### MCP 服务器
- Context7：库文档查询

---

**版本**：1.0（2026-06-03）
