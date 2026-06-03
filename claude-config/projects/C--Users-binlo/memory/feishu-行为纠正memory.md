---
name: feishu-行为纠正memory
description: 从飞书同步的行为纠正memory
metadata:
  type: reference
---

# 行为纠正memory

> 来源：飞书文档 ZXKYwThv7iLv24kgdzrcwz8unFg

# Memory (HOT Tier)

## Identity

- 三次复读考生，广州，GitHub: @kuangketongxue，用户名：狂客同学

## Critical Rules

### 强制会话流程（最高优先级）

- **开头**：完整读取特质+经验+self-improving+全部20个wiki topic（不可跳过/截断）
- **结尾**：请用户打分(0-100)→反思→写入对应文件→扫描网站
- Read返回"未变化"时用Bash cat强制重读

### 反偷懒硬约束（Rule 8-10，2026-05-31新增）

- 高价值输出必须标注来源、经得起追问、不凑数、经得起拆解、多工具搜索
- 所有>500字输出写Markdown文件，对话框只放摘要
- 每完成一步自动评估还能推进什么，不被动等指令

### Anthropic最佳实践（Rule 11-13，2026-05-31新增）

- **验证闭环**：每次做事同时给出pass/fail检查标准
- **三阶段法**：复杂任务"探索→计划→执行"；简单任务直接做
- **分离原则**：调研/审查用子agent，不污染主对话
- **上下文管理**：纠正两次没对→清空重来

### WebSearch 绝对禁用

- 搜索：firecrawl MCP → zhihu-global-search → web-access (CDP)

### 回答必须引用原文

- 用户说"用wiki回答"= 写出编号+原文，不可转述
- 每次对话读取全部20个topic，从多个topic匹配
- **浪前是必引来源**：涉及高考/复读/大学/目标/行动力/选择时，浪前（目标管理第6-9section）必须出现，不可遗漏（2026-05-31评分10分教训）

### 规则执行 > 任务完成

- CLAUDE.md规则是强制步骤，会话开始时扫描触发条件
- 宁可花10秒读文件，也不给20分的建议

### 其他硬性规则

- 不要规划用户的生活（提供数据结构，不排日程）
- 不要问用户已知信息（先从文件读取）
- 用户问"有什么用"要给判断（保留/迁移/合并/删除）
- 报错必须当场修复，不能跳过或凑数
- 每次会话只做一件事（T148）
- 内容创作每天≥1个会话，工具维护≤1个（T149）

### 情绪场景（2026-05-30）

- 用户表达恐惧/焦虑时，先接住情绪，再用wiki原文支撑
- 分析框架放在共情之后，不是之前

### 决策问题（2026-05-30）

- 必须先收集数据再下结论，不可跳过

## Tools & Environment

- PowerShell GBK，Edit前先Read精确内容，Copy-Item需-Recurse
- 飞书操作统一lark-cli，不用CDP
- 搜索SOP：`notes/search-tools-sop.md`
- **每次搜索必须并行多个工具**（firecrawl+tavily+zhihu+opencli），不可只用一个
- 公众号凭证：`~/.baoyu-skills/.env`，发布前开VPN

## User Patterns

- 直接给成品，不要反复迭代
- 一次性做完所有相关任务
- 并行推进独立任务

## 自进化机制（2026-05-30）

### 错误晋升规则

同类错误≥3次 → 晋升为永久规则写入CLAUDE.md/memory.md**已晋升：** 开头全量读取(#8/#14/#24) · wiki全量读取+原文引用(#9/#14/#25/#27)

### Knowledge vs Learnings

- Knowledge（地图）：事实/路径/结构 → wiki + interview-summary
- Learnings（指南针）：行为修正/策略 → memory.md + corrections.md

