---
name: feishu-memory-feedback-websearch
description: 从飞书同步的memory-feedback-websearch
metadata:
  type: reference
---

# memory-feedback-websearch

> 来源：飞书文档 W7Ruw4RjQiigAEkhYx5caGhTn5z

---

## name: feedback-websearch-forbidden-reminderdescription: 内置WebSearch在WARP代理下永远返回空结果，必须用search-tools-sop.md里的工具metadata:type: feedbackoriginSessionId: 2026-06-02

内置 WebSearch 在 Cloudflare WARP 代理环境下**永远返回空结果**，不是偶尔失败，是 100% 失败。

**Why:** 用户的网络环境是 WARP VPN，WebSearch 请求被代理拦截。CLAUDE.md Rule 1 已明确禁止，但 AI 仍多次违规使用（2026-06-02 TieZ 搜索时又用了）。

**How to apply:**

1. 看到搜索需求 → 先读 `notes/search-tools-sop.md` → 按场景选工具
1. **绝对禁止**调用内置 WebSearch
1. 搜索工具优先级：firecrawl → zhihu-global-search → gh CLI → opencli（YouTube/X）
1. 如果不小心调了 WebSearch 返回空，不要重试，立刻换工具

