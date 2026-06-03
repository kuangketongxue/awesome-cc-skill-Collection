---
name: feishu-memory-feedback-mandatory-score-v2
description: 从飞书同步的memory-feedback-mandatory-score v2
metadata:
  type: reference
---

# memory-feedback-mandatory-score v2

> 来源：飞书文档 KpE2wUws4iCiadkUe2jcdNrRnif

---

## name: feedback-mandatory-score-every-sessiondescription: 每次对话必须请用户打分(0-100)并真实复盘写入文件，不可跳过不可忘记metadata:node_type: memorytype: feedbackoriginSessionId: 2be94d0b-1b43-4293-9f9e-3bfb1943f539

每次对话结尾必须请用户打分（0-100）并复盘写入，无论对话多简单都不能跳过。

**Why:** 用户多次强调这是硬性要求。写规则但不执行=没做（T34/T27已覆盖）。打分是用户给agent的反馈信号，没有打分就无法迭代改进。

**How to apply:** 对话接近尾声时，主动问"请给本次对话打分（0-100）"。收到分数后写入复盘到 `~/.claude/projects/C--Users-binlo/memory/` 对应文件，并更新 MEMORY.md。同时执行特质沉淀+经验提炼。与 [[feedback-mandatory-session-flow]] 配合。

