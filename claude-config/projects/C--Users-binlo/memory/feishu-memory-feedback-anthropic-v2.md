---
name: feishu-memory-feedback-anthropic-v2
description: 从飞书同步的memory-feedback-anthropic v2
metadata:
  type: reference
---

# memory-feedback-anthropic v2

> 来源：飞书文档 NNoiwoqRsi25tHk5u3scsFTYn0g

---

## name: feedback-anthropic-best-practicesdescription: Anthropic官方5条AI协作最佳实践——验证闭环/上下文管理/三阶段法/分离原则/精确promptmetadata:node_type: memorytype: feedbackoriginSessionId: 69cf46fc-8c42-449d-b56c-c14150e6e7ef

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

