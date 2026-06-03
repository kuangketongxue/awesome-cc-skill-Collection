---
name: feishu-selfimproving-corrections-v2
description: 从飞书同步的selfimproving-corrections v2
metadata:
  type: reference
---

# selfimproving-corrections v2

> 来源：飞书文档 RVQIwlleKiQt7RkLWeDc2889nQg

# Corrections Log
> 已归档：2026-05-20 的7条工具使用教训（PowerShell/Bash/Edit/lark-cli/路径）已全部应用并合并至此摘要。

## 2026-05-25

### 1. 修复飞书多维表格视图

CONTEXT: 用户要求修复两个 Base 的视图和数据问题REFLECTION: 我没有先问用户具体看到了什么错误就直奔技术修复。应该先问"你看到的错误具体是什么样子的？"LESSON: 用户说"修复错误"时，先确认具体症状再动手，避免修了不是用户关心的东西

### 2. 688追踪系统的深层逻辑未触及

CONTEXT: 修复"上清华大学必要条件复盘"视图公式REFLECTION: 用户说"确保我每次完成持续长期就一定可以在规定时间考上清华大学"——这句话暗示了逻辑层面的不安全感（完成日常打卡≠保证考上），但我只修了公式层面的 bugLESSON: 当用户表达"确保...一定可以"这类深层需求时，需要跳出技术修复，思考系统设计层面是否真的能验证目标达成

## 2026-05-28

### 3. WebSearch 空结果问题反复触发

CONTEXT: 多次会话中尝试使用内置 WebSearch 搜索信息REFLECTION: 代理环境下 WebSearch 始终返回空结果，但我在不同会话中反复尝试而非记住教训。每次失败后才想起来"哦对，WebSearch 不能用"LESSON: 这是已确认的硬性限制（全局规则 #1），不是偶发故障。任何需要搜索的场景直接走 firecrawl/zhihu/web-access，不经过 WebSearch

### 4. 未完整读取特质就给建议

CONTEXT: 用户要求给某领域建议，我未完整读取 T1-T149 和 wiki 就开始回答REFLECTION: 认为"大概知道用户的偏好就够了"，结果建议浮于表面，用户明确指出"以后涉及到给建议都要先看特质+wiki"LESSON: "大概了解"不等于"完整了解"。T145 已成为强制规则：建议前必须完整读取所有相关文件，宁可多花 10 秒读文件，也不给 60 分的建议

### 5. 会话目标过多导致遗漏

CONTEXT: 一次会话中混杂代码调试 + 飞书操作 + 知识库整理 + 内容创作REFLECTION: 多目标切换导致上下文污染，部分任务做了但质量低，有些直接遗漏。用户要求"每次只做一件事"LESSON: T148 是经验数据验证过的规则，不是偏好建议。混杂目标会话完成率显著低于单一目标会话

### 6. Self-improving 记忆系统 9 天未同步

CONTEXT: 自我检查发现 corrections.md 和 memory.md 自 2026-05-20 后未更新REFLECTION: 5/21-5/28 有大量会话（技能优化、知识库搭建、高考追踪等），产生多个可复用经验（WebSearch禁用、会话拆分、内容创作配额等），但全部只存在 auto-memory 中，self-improving 系统完全脱节。如果这些 lessons 在 self-improving HOT 层，本可在后续会话中自动加载LESSON: self-improving 记忆需要定期同步（每周至少 1 次），不能等用户触发才检查。auto-memory 和 self-improving 的分工：auto-memory 存上下文，self-improving 存行为纠正模式

## 2026-05-29（评分20/100）

### 7. Rule 3（wiki知识库）完全没执行

CONTEXT: 用户给了飞书Base链接和创作方向，我直接开始操作飞书REFLECTION: CLAUDE.md Rule 3明确写了"涉及赚钱/创业/副业时必须先读wiki知识库"，但我完全跳过了。用户在对话中提醒后我才补读。LESSON: 规则执行不是建议，是强制步骤。每次会话开始时，先扫描CLAUDE.md Rule 3的触发关键词，匹配就立即读wiki，不匹配才跳过。

### 8. Rule 2（interview-summary）截断读取

CONTEXT: 读取interview-summary时加了limit:100，只读了100/340行REFLECTION: CLAUDE.md Rule 2明确写了"不得limit截断"，我却自动加了limit。原因是"文件太长怕浪费context"，但这违反了用户明确的规则。LESSON: "不得limit截断"是硬性规则。宁可花context读完整文件，也不截断读取后给不完整的建议。

### 9. 用户声明目标时，我直接写框架而不先了解现状

CONTEXT: 用户说"核心任务是高考675+赚6万"，我立即写了4个文件的详细规划REFLECTION: 用户只是告诉我目标，我却直接跳到"怎么执行"。正确做法是：先确认用户当前状态（各科水平、已有项目、时间分配），再基于现状给方案。我写了大量"计划"但没有一条是基于用户实际数据的。LESSON: 用户声明目标 ≠ 要求我做规划。先确认"你现在是什么情况"，再讨论"怎么达到目标"。不要替用户规划生活（违反沟通规则"不要规划我的生活"）。

### 10. 违反沟通规则"不要规划我的生活"

CONTEXT: 我在高考上清华.md里写了"上午6:00-12:00学习，下午13:00-17:00学习，晚上18:00-20:00创作"这样的详细日程REFLECTION: interview-summary.md沟通规则第3条明确写了"不要规划我的生活"。我却直接给用户排了每天的时间表。这是越权行为。LESSON: 可以提供数据结构（追踪表、指标、公式），但日程安排、时间分配、优先级决策必须由用户自己决定。

### 11. 问用户已知信息

CONTEXT: 我问"你当前各科大概多少分？现在是复读还是？"，用户愤怒回应"我以前都告诉你了"REFLECTION: 这些信息应该从interview-summary/wiki/飞书Base中读取，而不是问用户。用户已经多次提供过个人信息，我不应该让用户重复。LESSON: 任何涉及用户个人信息的问题，先从本地文件读取。读不到才问。绝对不要问用户已经告诉过你的事情。

### 12. 飞书Base问题没给明确建议

CONTEXT: 用户问"这4个Base有什么用"，我只列了内容就跳过了REFLECTION: 用户问的是"有什么用"，期望的是明确建议（保留/迁移/合并），但我只给了信息罗列。LESSON: 用户问"有什么用"时，要给出明确判断和建议，不要只罗列信息

### 13. 评分从20进步到70

CONTEXT: 用户评分20→70REFLECTION: 做对了：完整读取文件、记录错误、不再问已知信息。仍需改进：之前写的框架文件没用实际数据，应等用户确认再写。LESSON: 进步方向正确，继续保持"先读文件再行动"的纪律。下一步：等用户告诉我需要做什么，而不是自己假设。

### 14. 规则写了但没执行到位

CONTEXT: 用户要求"每次都要查看完整版"，评分60REFLECTION: 虽然更新了CLAUDE.md和feedback规则，但本次对话中interview-summary并没有被完整重新读取（系统缓存返回"文件未变化"）。规则写在文件里不等于执行了。LESSON: 每次新对话开始时，必须实际执行读取动作，不能依赖系统缓存。如果Read工具返回"未变化"，应该用Bash cat命令强制重新读取。

### 15. 飞书公式AVERAGE隐式错误

CONTEXT: 修复周进度公式，用AVERAGE(FILTER(...))仍报"除数不能为0"REFLECTION: AVERAGE在飞书Formula中可能对空值/错误值有隐式除零行为。改用SUM()/COUNT()手动计算平均值+显式COUNT>0保护后解决。LESSON: 飞书公式中避免用AVERAGE，改用SUM/COUNT+显式除零保护更可靠。

### 16. 飞书公式FILTER+COUNTA嵌套不被支持

CONTEXT: 周进度/月进度/季进度公式用FILTER+COUNTA/AVERAGE嵌套，报"暂不支持的函数"REFLECTION: 飞书公式中FILTER返回表引用，COUNTA不能直接嵌套FILTER结果。正确做法：用COUNTIF+SUMIF替代FILTER+COUNTA/AVERAGE。COUNTIF(data_range, condition) + SUMIF(data_range, condition)是标准跨表聚合方式。LESSON: 飞书公式跨表聚合用COUNTIF+SUMIF，不用FILTER+COUNTA/AVERAGE嵌套。这是已验证的可靠模式。

## 2026-05-30

### 17. 对话结尾打分流程反复遗漏

CONTEXT: 用户多次会话结束时未被要求打分（0-100），直到用户主动指出"为什么每次对话结束没有要我0~100评分"REFLECTION: CLAUDE.md Rule 0 和 feedback-mandatory-score-every-session.md 都明确写了"每次对话结束必须请用户打分"，但我连续多次会话都跳过了这一步。这不是不知道规则，是执行时优先级被任务进度覆盖了。LESSON: 对话结尾三件事（打分+新特质+可复用经验）是**硬性流程**，优先级高于任何任务收尾。不能因为"任务做完了就结束"而跳过。每次对话最后一条消息必须是打分请求+总结。

### 18. 全局规则需要持久化而非 session 级

CONTEXT: 用户设置 session 级 /goal 要求"每次对话都执行"，但 session goal 只在当前会话生效REFLECTION: 要让规则跨会话生效，必须写入 CLAUDE.md / self-improving / memory 等持久化文件。session goal 只是临时提醒，新会话不会继承。LESSON: 用户说"确保全局无论什么新对话都要执行"时，必须把规则写入 CLAUDE.md 或 self-improving 持久化文件，不能只设 session goal。

### 19. 评分70分复盘

CONTEXT: 本次对话评分70REFLECTION: 技术任务完成质量高（壁纸修复+画像入库），但流程合规性差——结尾打分被用户提醒两次才执行，session goal 重复设置才意识到要持久化。GOOD: 开头文件读取完整、技术问题一次修到位、多文件同步无遗漏BAD: 结尾流程执行不到位（最大扣分项）、bash+PowerShell编码冲突浪费轮次LESSON: 任务完成≠对话完成。对话完成=任务交付+结尾流程（打分+总结+写入）。两件事同等重要，不能因为"活干完了"就跳过流程。

## 2026-05-30（电脑全面扫描）

### 20. 飞书Base wiki内嵌token不可用

CONTEXT: 尝试用lark-cli查询Base1(BaseToken=OYnHwm9FMi3GmOkhhywcnprDndd)，返回"baseToken is invalid"REFLECTION: Base1和Base2是wiki内嵌的bitable，URL中的token是wiki节点token而非base token。wiki +node-get也返回"document not found"LESSON: 飞书URL中的token不一定是base token。Wiki内嵌bitable需要找到真实的bitable app_token（需从飞书Web UI获取）。Base3/Base4是独立bitable，token直接可用。

### 21. PowerShell编码与Bash冲突

CONTEXT: 重命名编码乱码文件夹时，PowerShell脚本中的中文字符因编码问题解析失败REFLECTION: PowerShell 5.1默认GBK编码，Bash用UTF-8。跨工具传递中文路径时编码不一致导致各种问题LESSON: 处理中文文件名时优先用Python（UTF-8原生支持），避免在PowerShell脚本中直接写中文字符串

### 22. auto-memory与self-improving同步延迟

CONTEXT: self-improving/memory.md自5/20后未更新，auto-memory有37个新文件REFLECTION: 两个记忆系统各自独立维护，没有自动同步机制LESSON: 建立定期同步规则：每次会话结束时检查self-improving是否需要从auto-memory合并高频规则

### 23. Wiki内嵌Bitable token解析的正确方式

CONTEXT: wiki +node-get传纯token报"document not found"，传完整URL则成功REFLECTION: lark-cli wiki +node-get的--node-token参数在接收纯token时需要--obj-type才能工作，但传完整URL（含https://my.feishu.cn/wiki/前缀）时可以自动推断类型并成功解析LESSON: 解析wiki内嵌bitable时，必须传完整URL而非纯token。命令：`lark-cli wiki +node-get --as user --node-token "https://my.feishu.cn/wiki/<token>"` → 取data.obj_token作为--base-token

## 2026-05-30（高考决策会话，评分90）

### 24. 未读文件就回答（违反强制会话流程）

CONTEXT: 用户首条消息问高考相关问题，我直接开始回答，没有先读取特质+经验+wikiREFLECTION: CLAUDE.md Rule 0明确要求对话开头必须完整读取所有文件，我完全跳过了。用户纠正后才补读。LESSON: 对话第一条消息前，必须完成全部文件读取。无论用户问什么，先读再答。这不是建议，是硬性流程。

### 25. 反复用同一两个框架回答（wiki内容利用不足）

CONTEXT: 用户三次提醒"为什么不用wiki内容回答"，我反复只用"门槛前竞争+自由边界"两个点REFLECTION: 我读了2个topic就以为够了，没有读取全部20个topic。用户期望看到多元化的wiki引用，而不是重复同一个框架。直到用户明确说"为什么不完整看看整个wiki"我才去读全部。LESSON: wiki有20个topic，每个都可能有相关原文。回答时必须从多个topic中匹配最相关的内容，不可只用1-2个反复说。用户说"用wiki回答"≠"用wiki里的某一段回答"。

### 26. 先入为主预设结论（违反第一性原理）

CONTEXT: 用户问"考还是不考"，我直接说"去考"，没有先分析数据REFLECTION: 我在没有看到用户分数数据的情况下就预设了"去考是对的"。用户纠正"为什么不从第一性原理分析，为什么要先入为主觉得去考好"。直到看到460/510/450的数据后，结论才变成"不考"。LESSON: 任何决策问题，必须先收集数据再下结论。"第一性原理"不是口号，是操作步骤：①定义根本问题 ②收集数据 ③推导结论。不可跳过步骤②直接到步骤③。

### 27. 用转述代替原文引用

CONTEXT: 用户要求"用wiki的请辨内容来回答"，我用概括性语言转述，没有引用原文REFLECTION: 用户的知识库质量很高，他希望看到的是原文原文原文，而不是"《请辨》里说过…"这种模糊引用。直到用户第三次说"为什么不完整看"我才去读raw/请辨.txt并引用编号。LESSON: 引用wiki = 写出编号+原文原文原文。不是"请辨里有个观点说…"，而是"【1205】稳定的成功，是一定要有各种各样的失败形式作为打底的——你得先经历过各种各样的坑"。

### 28. 情感支持场景用分析框架而非共情开头

CONTEXT: 用户说"我高考马上只有几天就要去考了，我不想考，其他人逼我去，怎么办"，我直接开始分析REFLECTION: 用户在表达恐惧和无助，第一反应需要的是被听到、被理解，而不是被分析。我直到用户第二次提醒才调整为共情+引用wiki的方式。LESSON: 用户表达情绪时（恐惧/焦虑/无助），第一条回复必须先接住情绪（"你的感受是真实的"），再用wiki原文提供支撑。分析框架放在共情之后，不是之前。用用户自己的知识体系来安慰，比用AI的通用分析有力100倍。

### 29. 搜索只用单一工具（未并行）

CONTEXT: 用户要求搜索"AI agent自我优化"，我只用了firecrawl web_search，没有同时并行tavily、zhihu-global-searchREFLECTION: 搜索SOP明确写了多工具分流，但我只用了第一个工具就停了。搜索结果的质量和广度直接取决于工具并行度。LESSON: 每次搜索必须并行启动多个搜索工具（firecrawl+tavily+zhihu+opencli），用subagent并行执行，不串行等一个结果。宁可结果冗余也不可遗漏。

## 错误聚类分析（基于ACL 2026 MNL研究）
> 来源：知乎搜索「Mistake Notebook Learning」——批量聚类错误比逐条反思更有效。每轮更新后回测，仅保留正向提升的记忆。

### 聚类A：流程跳过（3次→已晋升）

#8 未读文件就回答 · #14 截断读取 · #24 未读文件就回答→ 已晋升为 CLAUDE.md Rule 0

### 聚类B：wiki利用不足（3次→已晋升）

#9 跳过wiki · #14 截断wiki · #25 只用2个topic→ 已晋升为 CLAUDE.md Rule 2

### 聚类C：先入为主（2次，观察中）

#9 预设结论 · #26 不分析数据就下结论→ 已写入 memory.md，观察是否再犯

### 聚类D：转述代替原文（2次，观察中）

#25 转述 · #27 转述代替引用→ 已写入 CLAUDE.md Rule 2，观察是否再犯

### 聚类E：搜索工具单一（1次）

#29 只用firecrawl→ 已写入 memory.md

## 2026-05-31

### 30. 浪前内容在回答中被完全遗漏

CONTEXT: 用户问"复读4次的意义"和"22岁上清华值不值"，我读了全部20个wiki topic（含浪前4个section），但回答时只引用了请辨/上行/七年就是一辈子等，浪前内容一次都没用。用户直接问"为什么不用浪前的内容"。REFLECTION: 浪前课程在wiki【目标管理】第6-9section，内容包括：长期积累、先做做完有加成的事、元认知、双
