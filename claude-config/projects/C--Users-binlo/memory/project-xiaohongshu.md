---
name: project-xiaohongshu
description: 小红书项目：AI日报自动化 + 内容运营
metadata: 
  node_type: memory
  type: project
  originSessionId: 308a9ebb-eae4-4016-8699-543cfab87ff2
---

## 项目概述

**冬之街 — AI内容创作者**

### 两条内容线
1. **AI日报**：每日精选AI热点，自动化采集→筛选→图卡→发布
2. **AI漫剧**：AI生成漫剧视频，创意内容

### 目标受众
- 对AI赚钱/学习感兴趣的年轻人
- AI工具爱好者
- 大学生/刚毕业想用AI提效的人

### 品牌标识
**冬之街** — 贯穿所有内容触点

---

## 核心自动化（AI日报）

### 数据流
```
6源采集 → AI筛选 → 图卡+文案 → 小红书发布
scripts/collect.py → scripts/process.py → xhs/generate_cards.py + xhs/generate_caption.py → xhs/publish.py
```

### 数据源（6个）
| 源 | 方式 | 说明 |
|---|---|---|
| aihot精选API | REST+浏览器UA | 必须带UA否则403 |
| 橘鸦Juya | 知乎搜索 | SPA页面无法直接抓 |
| 数字生命卡兹克 | 今天看啥专栏 | jintiankansha.me |
| 夕小瑶科技说 | RSS | decemberpei.cyou |
| 歸藏AI工具箱 | 知乎搜索 | 飞书超时兜底 |
| GitHub Trending | HTML爬取 | 偶尔超时 |

**关键限制**：每源限10条（MAX_PER_SOURCE），防止单源霸榜

### AI筛选
- API：LongCat-2.0-Preview（api.longcat.chat/anthropic）
- 格式：Anthropic messages（Authorization: Bearer）

### 图卡生成
- 尺寸：1080×1440
- 风格：暗黑赛博风

---

## 项目路径

| 文件 | 路径 |
|------|------|
| 项目根目录 | `~/Desktop/小红书/` |
| 采集脚本 | `scripts/collect.py` |
| 处理脚本 | `scripts/process.py` |
| 图卡生成 | `xhs/generate_cards.py` |
| 文案生成 | `xhs/generate_caption.py` |
| 发布脚本 | `xhs/publish.py` |
| 选题库 | `topic-bank.md` |
| 内容排期 | `content-calendar.md` |
| 数据复盘 | `data-review.md` |
| 对标分析 | `competitor-analysis.md` |

---

**Why:** 用户的小红书运营项目，包含自动化工具链和内容规划
**How to apply:** 涉及小红书相关任务时参考此配置
