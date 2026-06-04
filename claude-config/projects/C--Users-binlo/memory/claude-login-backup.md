---
name: claude-login-backup
description: "If Claude Code prompts for login, restore from backup instead of re-authenticating"
metadata: 
  node_type: memory
  type: reference
  originSessionId: 96a059e4-ccd7-4308-9ff5-9c03e3ee2498
---

不要随意清理数据，如果 Claude Code 弹出要登录就恢复之前的备份即可。

**Why:** 用户曾因清理数据导致需要重新登录，备份可以避免这个麻烦。

**How to apply:** 遇到 Claude Code 要求登录时，优先从备份恢复，而不是重新登录。
