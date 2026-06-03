---
name: feishu-memory-feedback-mandatory-session-v2
description: 从飞书同步的memory-feedback-mandatory-session v2
metadata:
  type: reference
---

# memory-feedback-mandatory-session v2

> 来源：飞书文档 NlTHwSwkgiXKRnkrj6EcLnNEnie

---

## name: feedback-mandatory-session-flowdescription: 每次对话必须执行：开头读wiki+特质+经验，结尾打分+复盘+保存metadata:node_type: memorytype: feedbackoriginSessionId: d3b36f3e-a2c6-4eda-b621-d44700cb364c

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

