---
name: feishu-feedback
description: 所有反馈规则和纠正记录合集
metadata: 
  node_type: memory
  type: reference
  originSessionId: 87867860-7534-4a75-a1df-692d88e2b152
---

# Feedback 合集

> 所有从飞书同步的反馈规则和纠正记录，按主题分类

---

## memory-feedback_feishu-reading v2

> 来源：飞书文档 VEAwwdnZnitEQskab8rclAF6nBe

---

## name: feishu-reading-base-mandatorydescription: 阅读笔记必须沉淀到飞书「阅读&赚钱」多维表格，不存本地文件metadata:node_type: memorytype: referenceoriginSessionId: 0f575528-6b9c-48ff-b678-213d51b6bdb2

# 阅读笔记必须沉淀到飞书「阅读&赚钱」Base

用户做阅读笔记时，所有内容必须写入飞书多维表格「阅读&赚钱」（Base Token: TnTpb4IpzaA1xxsH48ucdYW7nDc），不存本地文件。

**Why:** 用户电脑内存不够，知识层全部搭建在飞书多维表格中。本地只保留系统级配置（Claude Code memory等），不存知识内容。

**How to apply:**

1. 用户口述/粘贴阅读笔记 → 写入 Base1「浪前前哨战」表（观点/公式类）或「阅读笔记」表（书摘/收获类）
1. 前哨战/请辨/上行等内容 → 「浪前前哨战」表
1. 书籍/文章阅读笔记 → 「阅读笔记」表
1. 赚钱项目/副业灵感 → 「赚钱」表
1. 不再写入本地 `wiki/topics/` 或 `notes/` 目录（系统配置除外）
1. 操作前先读 `~/Desktop/wiki/feishu-bases/base1-阅读赚钱.md` 获取表结构

参考：[[feedback_opencli-search-priority]]

---

## memory-feedback_no_private v2

> 来源：飞书文档 LZqMw8anniP34fkt09IclOasnLf

---

## name: feedback_no_private_in_open_sourcedescription: 凡是涉及开源到 GitHub 的操作，必须检查并排除所有隐私文件metadata:node_type: memorytype: referenceoriginSessionId: e75c551b-cff0-4946-93e8-3fb429251fdf

开源到 GitHub 前，必须检查以下内容并排除所有隐私信息：

## 必须排除的文件类型

1. **AI 协作规则**：CLAUDE.md、AGENTS.md（含项目约定、路径、端口等内部信息）
1. **配置/计划**：DOMAIN_PLAN.md、.env.local、settings.json、credentials 等
1. **包信息**：package.json（可能含作者邮箱等个人信息）
1. **敏感数据**：含用户名、路径、端口映射、API Key 的任何文件
1. **本地记录**：notes/ 目录下的个人文档（如 interview-summary.md）
1. **用户评价/反馈**：含真实用户信息或内部反馈的文件

## 操作流程

1. `git status` 检查所有待提交文件
1. 逐文件判断是否包含隐私信息
1. 有隐私的文件：
	- 尚未 track：加入 `.gitignore`
	- 已 track：`git rm --cached <file>` + 添加到 `.gitignore`
1. 确保 `.gitignore` 中包含所有排除规则
1. `git status` 最终确认无隐私文件
1. 如隐私文件已被早期 commit 包含，应警告用户是否需 `git filter-branch` 彻底清除历史

**Why:** 用户明确说"不要把隐私开源到 GitHub"。CLAUDE.md 含本地路径、项目约束、端口等内部信息；DOMAIN_PLAN.md 含域名购买偏好和个人邮箱；package.json 含作者信息。**How to apply:** 任何 `git push` 到公开仓库前必须执行以上检查流程，不得遗漏。

---

## memory-feedback_pua-skill-loading v2

> 来源：飞书文档 QP14whq3jiVVrlkL3YpcFPiAn9f

---

## name: feedback_pua-skill-loadingdescription: "PUA skill 加载方式 — 顶层 skill 只有 \"pua\"，子模式用 Read 读 references 目录"metadata:node_type: memorytype: referenceoriginSessionId: 752e7c99-3a29-4592-8b43-db5c2553b590

PUA 插件注册在 `~/.claude/plugins/pua/`，Skill tool 只识别顶层名称 `pua`，不支持 `pua:pua`/`pua:p7` 等子技能格式。

**Why:** Skill tool 的 `plugin:skill` 语法在当前版本不支持，调用 `Skill("pua:pua")` 会报 "Unknown skill"。

**How to apply:**

- 加载 PUA → `Skill("pua")`
- PUA 子模式（p7/p9/p10/pro 等）→ `Read("~/.claude/plugins/pua/references/p7-protocol.md")` 等
- 展示协议 → `Read("~/.claude/plugins/pua/references/display-protocol.md")`
- 方法论 → `Read("~/.claude/plugins/pua/references/methodology-{company}.md")`
- 禁止使用 `Skill("pua:xxx")` 格式，会报错

---

## memory-feedback_wechat-publish v2

> 来源：飞书文档 XgEnw3ZTgiDTNEkH9gLcIe1Qn7e

---

## name: feedback_wechat-publish-workflowdescription: 微信公众号发布必须用两步法（先 md→HTML 再 API 发布），cover 必填，npx 子进程在 Windows 会卡死metadata:node_type: memorytype: referenceoriginSessionId: 0bf60e27-4745-4d20-8e31-701319394f91

# 微信公众号文章发布工作流（两步法）

## 核心规则

**禁止一步到位**：`wechat-api.ts` 内部用 `spawnSync("npx", ...)` 调用 markdown 转换，在 Windows 上会永久卡死。必须分两步执行。

## 正确流程

### Step 1: Markdown → HTML
```bash
cd "$HOME/.claude/skills/baoyu-post-to-wechat/scripts"
bun md-to-wechat.ts <markdown文件路径> --theme default

```

输出 JSON 包含 `htmlPath`（临时 HTML 文件路径）和 `title`、`summary`。

### Step 2: HTML → 微信草稿箱
```bash
bun wechat-api.ts <htmlPath> --theme default --title "标题" --author "狂客同学" --cover <封面图路径>

```

- `--cover` **必填**，文章类型 `news` 需要封面图
- `--author` 不传则读 EXTEND.md 的 `default_author`（已配为「狂客同学」）
- 凭证自动从 `~/.baoyu-skills/.env` 读取

### 封面图要求

- 尺寸推荐 900×383 或 2.35:1 比例
- 格式 PNG/JPG
- 可用 Python PIL 快速生成纯色+标题封面

## 凭证与配置

| 文件 | 内容 |
|------|------|
| `~/.baoyu-skills/.env` | WECHAT_APP_ID + WECHAT_APP_SECRET |
| `~/.baoyu-skills/baoyu-post-to-wechat/EXTEND.md` | 主题、署名、评论等偏好 |

## 已踩坑

1. **npx 卡死**：Windows 上 `spawnSync("npx", ["-y", "bun", ...])` 会挂起 → 必须手动分两步
1. **无封面报错**：`No cover image` → 必须传 `--cover`
1. **IP 白名单**：首次使用需在微信公众平台添加服务器 IP 到白名单

**Why:** 一步法在 Windows 上必然卡死，两步法稳定可用。**How to apply:** 每次发布公众号文章都走这个流程，不要尝试直接 `bun wechat-api.ts <.md>`。

---

## memory-feedback-anthropic v2

> 来源：飞书文档 NNoiwoqRsi25tHk5u3scsFTYn0g

---

## name: feedback-anthropic-best-practicesdescription: Anthropic官方5条AI协作最佳实践——验证闭环/上下文管理/三阶段法/分离原则/精确promptmetadata:node_type: memorytype: referenceoriginSessionId: 69cf46fc-8c42-449d-b56c-c14150e6e7ef

# Anthropic官方AI协作最佳实践

来源：Anthropic《Best practices for Claude Code》+ 《Building Effective Agents》

## 5条核心洞察

### 1. 验证闭环

AI最大瓶颈不是能力，是缺乏自我验证机制。没有pass/fail信号，AI只能"看起来做完了"就停。→ 每次让AI做事，同时给出检查标准。已写入CLAUDE.md Rule 11。

### 2. 上下文管理

上下文窗口是AI协作核心资源。纠正超过两次还没对=上下文被失败方案污染，清空重来远好过继续纠缠。→ 不同任务间清空上下文；纠正两次没对立刻清空+写更好的prompt重来。

### 3. 三阶段法

直接让AI编码可能解决错误的问题。推荐：探索→计划→实现→提交。简单任务跳过计划。→ 已写入CLAUDE.md Rule 12。

### 4. 分离原则

子agent做调研（不污染主context），审查用新context的子agent（没有"是我写的所以对"的认知偏差）。→ 已写入CLAUDE.md Rule 13。

### 5. 精确prompt

模糊prompt = 给自己准备更多纠正回合。每个prompt至少包含：做什么+在哪里+怎么验证。→ 用"参考X文件的模式来做Y"而不是"做一个Y"。

---

## memory-feedback-mandatory-score v2

> 来源：飞书文档 KpE2wUws4iCiadkUe2jcdNrRnif

---

## name: feedback-mandatory-score-every-sessiondescription: 每次对话必须请用户打分(0-100)并真实复盘写入文件，不可跳过不可忘记metadata:node_type: memorytype: referenceoriginSessionId: 2be94d0b-1b43-4293-9f9e-3bfb1943f539

每次对话结尾必须请用户打分（0-100）并复盘写入，无论对话多简单都不能跳过。

**Why:** 用户多次强调这是硬性要求。写规则但不执行=没做（T34/T27已覆盖）。打分是用户给agent的反馈信号，没有打分就无法迭代改进。

**How to apply:** 对话接近尾声时，主动问"请给本次对话打分（0-100）"。收到分数后写入复盘到 `~/.claude/projects/C--Users-binlo/memory/` 对应文件，并更新 MEMORY.md。同时执行特质沉淀+经验提炼。与 [[feedback-mandatory-session-flow]] 配合。

---

## memory-feedback-mandatory-session v2

> 来源：飞书文档 NlTHwSwkgiXKRnkrj6EcLnNEnie

---

## name: feedback-mandatory-session-flowdescription: 每次对话必须执行：开头读wiki+特质+经验，结尾打分+复盘+保存metadata:node_type: memorytype: referenceoriginSessionId: d3b36f3e-a2c6-4eda-b621-d44700cb364c

# 强制会话流程（每次必须执行）

**Why:** 用户多次因agent未执行此流程而给低分（20/100）。这不是建议，是硬性执行步骤。

## 对话开头（必须执行，不可跳过，必须读完整版）

1. 完整读取 `~/.claude/projects/C--Users-binlo/memory/user_traits_unified.md` — 所有特质，一行都不能少
1. 完整读取 `notes/interview-summary.md` — 所有经验，一行都不能少，禁止limit截断
1. 完整读取 `~/self-improving/memory.md` — HOT层行为纠正
1. 完整读取 `~/Desktop/wiki/README.md` → 根据话题读取对应topic全文
1. 完整读取 `~/self-improving/corrections.md` — 最近错误记录

## 对话结尾（必须执行，不可跳过）

1. 主动请用户打分（0-100）
1. 收到分数后反思：做得好的/做得差的/改进方案
1. 保存到对应位置：
	- 新特质 → `~/.claude/projects/C--Users-binlo/memory/user_traits_unified.md`
	- 新经验 → `notes/interview-summary.md`
	- 行为纠正 → `~/self-improving/corrections.md` + `memory.md`
	- 知识库更新 → `~/Desktop/wiki/topics/` 对应文件
	- 项目信息 → `~/.claude/projects/C--Users-binlo/memory/` 对应项目文件
1. 更新 `~/.claude/projects/C--Users-binlo/memory/MEMORY.md` 索引

**How to apply:** 每次收到用户消息时，先检查是否已完成开头读取。每次准备结束对话时，先执行结尾流程。

---

## memory-feedback-websearch

> 来源：飞书文档 W7Ruw4RjQiigAEkhYx5caGhTn5z

---

## name: feedback-websearch-forbidden-reminderdescription: 内置WebSearch在WARP代理下永远返回空结果，必须用search-tools-sop.md里的工具metadata:type: referenceoriginSessionId: 2026-06-02

内置 WebSearch 在 Cloudflare WARP 代理环境下**永远返回空结果**，不是偶尔失败，是 100% 失败。

**Why:** 用户的网络环境是 WARP VPN，WebSearch 请求被代理拦截。CLAUDE.md Rule 1 已明确禁止，但 AI 仍多次违规使用（2026-06-02 TieZ 搜索时又用了）。

**How to apply:**

1. 看到搜索需求 → 先读 `notes/search-tools-sop.md` → 按场景选工具
1. **绝对禁止**调用内置 WebSearch
1. 搜索工具优先级：firecrawl → zhihu-global-search → gh CLI → opencli（YouTube/X）
1. 如果不小心调了 WebSearch 返回空，不要重试，立刻换工具

---

## memory-feedback-wiki-must-use v2

> 来源：飞书文档 JVtVweGkAiNbUAkcpD2cuW6tnTd

---

## name: feedback-wiki-must-use-original-textdescription: 回答涉及wiki主题时必须引用原文，不能用自己的话概括代替metadata:node_type: memorytype: referenceoriginSessionId: 2be94d0b-1b43-4293-9f9e-3bfb1943f539

回答涉及wiki主题时，必须引用 wiki 原文内容，不能用自己的话概括或重新表述代替。

**Why:** 用户明确要求"要用原文回答"。wiki 里的内容是用户精心整理的知识（上行/请辨/前哨战等），用自己的话替代会丢失原始观点的精确性和力度。原文引用 = 忠实于知识源头，概括 = 信息衰减。

**How to apply:**

1. 回答前先读对应的 wiki topic
1. 引用时标注来源（如"《上行》P197-198"或"前哨战老王"）
1. 用自己的话补充理解是可以的，但核心观点必须是原文
1. 与 CLAUDE.md 规则 3（回答前查 wiki）配合执行
