---
name: feishu-memory-feedback_pua-skill-loading-v2
description: 从飞书同步的memory-feedback_pua-skill-loading v2
metadata:
  type: reference
---

# memory-feedback_pua-skill-loading v2

> 来源：飞书文档 QP14whq3jiVVrlkL3YpcFPiAn9f

---

## name: feedback_pua-skill-loadingdescription: "PUA skill 加载方式 — 顶层 skill 只有 \"pua\"，子模式用 Read 读 references 目录"metadata:node_type: memorytype: feedbackoriginSessionId: 752e7c99-3a29-4592-8b43-db5c2553b590

PUA 插件注册在 `~/.claude/plugins/pua/`，Skill tool 只识别顶层名称 `pua`，不支持 `pua:pua`/`pua:p7` 等子技能格式。

**Why:** Skill tool 的 `plugin:skill` 语法在当前版本不支持，调用 `Skill("pua:pua")` 会报 "Unknown skill"。

**How to apply:**

- 加载 PUA → `Skill("pua")`
- PUA 子模式（p7/p9/p10/pro 等）→ `Read("~/.claude/plugins/pua/references/p7-protocol.md")` 等
- 展示协议 → `Read("~/.claude/plugins/pua/references/display-protocol.md")`
- 方法论 → `Read("~/.claude/plugins/pua/references/methodology-{company}.md")`
- 禁止使用 `Skill("pua:xxx")` 格式，会报错

