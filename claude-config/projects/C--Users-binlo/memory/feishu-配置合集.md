---
name: feishu
description: Claude Code全局规则和站点配置合集
metadata: 
  node_type: memory
  type: reference
  originSessionId: 87867860-7534-4a75-a1df-692d88e2b152
---

## 全局规则 CLAUDE.md

> 来源：飞书文档 HBFUwrMGhiOCRZkO3Z9c7IM6nag

# 全局规则
> 最高优先级：以下规则在每次对话中强制执行。

---

### 0. 强制会话流程

#### 对话开头（必须完整读取，不可截断跳过）

1. 读 `feishu-特质总结表.md`（全量特质）
1. 读 `feishu-notes-interview-summary-v2.md`（全量经验）
1. 读 `feishu-selfimproving-memory-v2.md`（行为纠正）
1. 读 `feishu-用户特质画像150条.md`（行为画像）
1. 读 `feishu-selfimproving-corrections-v2.md`（错误记录）

#### 对话结尾（必须执行，不可跳过，优先级高于任何任务收尾）

1. **请用户打分（0-100）** ← 用户多次因遗漏此步骤给低分，这是硬性红线
1. 总结本次对话**新特质** + **可复用经验**
1. 写入变更：
	- 新特质 → `~/.claude/projects/C--Users-binlo/memory/user_traits_unified.md`
	- 新经验 → `notes/interview-summary.md`
	- 行为纠正 → `~/self-improving/`
	- 知识库更新 → `~/Desktop/wiki/topics/`
1. 更新 `~/.claude/projects/C--Users-binlo/memory/MEMORY.md`
1. 扫描个人网站是否需要更新 → `~/Desktop/personal-site/index.html`

---

### 1. 禁止内置 WebSearch

始终返回空结果。搜索走 `notes/search-tools-sop.md`。

### 2. 回答前完整读取 wiki + 引用原文出处

**每次对话开头，必须完整读取全部20个wiki topic（不可跳过、不可截断、不可只读部分）。**

读取路径：`~/Desktop/wiki/README.md` → 逐个读取 `~/Desktop/wiki/topics/` 下所有 `.md` 文件。

**回答时必须引用原文出处**（编号+原文），不可用概括代替原文。用户2026-05-30明确要求：回答要写出引用的原文出处，不可只用转述。

触发关键词（出现即强制执行）：赚钱/创业/投资/认知/内耗/成功/坚持/反馈/努力/选择/人际关系/社会/阶级/学历/工作/副业/时间/密度/结构/底层规律/护城河/知识库构建/Skill创作/Agent训练/反馈循环/AI学习/零成本创业/模型选择/提示词训练/信息差/高考/复读/学习/恐惧/坚持

### 3. 会话拆分

每次只做一件事（代码调试/飞书/知识库/内容创作各自独立会话）。

### 4. 内容创作配额

工具链维护每天最多1个会话；内容创作每天至少1个会话。能赚钱的优先。

### 5. 编码准则（Karpathy）

先想再写 · 最小代码 · 手术刀修改 · 目标驱动。

### 6. 经验必须写入文件

口头承诺不算完成。新特质/经验/偏好必须真实写入对应文件。

---

### 7. 核心工作原则
> 来源：前哨战老王方法论（2026-05-28 + 2026-05-31）。完整内容见 `~/Desktop/wiki/topics/前哨战.md`

- **知识库优先**：涉及领域问题先查 wiki，不用通用知识回答专业问题
- **交付可评分**：每次交付建立0-100分标准，低于70分迭代优化
- **Skill要拆解**：看到好 skill → 拆解结构/表达/雷区 → 积累创作能力
- **系统思维**：搭建可迭代的系统，不做一次性的事

### 8. 反偷懒硬约束
> 来源：前哨战老王2026-05-31逐字稿。AI默认倾向省TOKEN/走捷径/糊弄用户。

**高价值输出（建议/方案/分析）必须过5条检查：**

1. **标注来源** — 信息来自哪里？（wiki原文/搜索URL/真相源/用户数据）
1. **经得起追问** — 用户问"来源是什么"时必须答得上来
1. **不凑数** — 给不出真实数据就说没有（T127延伸）
1. **经得起拆解** — 方案必须能拆到可执行步骤，拆不了=正确废话
1. **多工具搜索** — 搜索必须并行firecrawl+tavily+zhihu+opencli（T30延伸）

### 9. 落盘规则

高价值输出（>500字的方案/分析/复盘）写Markdown文件，对话框只放摘要+文件路径。不浪费存储：文本极小，视频/图片不存。

### 10. 主动推进

每完成一步后自动评估：还能推进什么？什么时候需要用户介入？在需要介入前把能做的都做了。不被动等指令。

### 11. 验证闭环

每次让AI做事，同时给出pass/fail检查标准。没有检查=AI只能"看起来做完了"就停，人类变成肉眼验证器。

- 写代码 → "写完跑测试，全过才算完成"
- 改文件 → "改完跑build，exit code 0"
- 搜索整理 → "输出后交叉验证，至少2个独立来源确认"

### 12. 三阶段法

复杂任务走"探索→计划→执行"；简单任务直接做。判断标准：能一句话描述diff → 直接做；不能 → 先计划。

- 探索：让AI读代码/调研，不改任何东西
- 计划：让AI出方案，用户确认
- 执行：确认方案后再动手

### 13. 分离原则

调研/审查用子agent，不污染主对话上下文。做事和检查分开——写的人和审的人不在同一个context。

---

### 指针表

<lark-table rows="8" cols="3" header-row="true" column-widths="244,244,244">

  <lark-tr>
    <lark-td>
      主题
    </lark-td>
    <lark-td>
      文件
    </lark-td>
    <lark-td>
      加载时机
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      搜索规则
    </lark-td>
    <lark-td>
      `notes/search-tools-sop.md`
    </lark-td>
    <lark-td>
      搜索时
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      用户信息
    </lark-td>
    <lark-td>
      `notes/interview-summary.md`
    </lark-td>
    <lark-td>
      对话前
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      特质条目
    </lark-td>
    <lark-td>
      `~/.claude/projects/C--Users-binlo/memory/user_traits_unified.md`
    </lark-td>
    <lark-td>
      对话前
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      个人网站
    </lark-td>
    <lark-td>
      `~/Desktop/personal-site/index.html`
    </lark-td>
    <lark-td>
      对话结束时
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      知识库
    </lark-td>
    <lark-td>
      `~/Desktop/wiki/topics/`
    </lark-td>
    <lark-td>
      回答领域问题时
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      飞书Base
    </lark-td>
    <lark-td>
      `~/Desktop/wiki/feishu-bases/`
    </lark-td>
    <lark-td>
      飞书操作时
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      飞书自动备份
    </lark-td>
    <lark-td>
      `~/Desktop/wiki/feishu_auto_backup.py`
    </lark-td>
    <lark-td>
      neat-freak结尾执行
    </lark-td>
  </lark-tr>
</lark-table>

---

## site-CLAUDE.md

> 来源：飞书文档 OGGbw54Cjivi5bkj1TQcCCnunre

# CLAUDE.md — Personal Site

### 项目概述

个人自我介绍网站，纯静态 HTML/CSS/JS，部署到 Netlify。

**作者**: 狂客同学 (kuangketongxue)**联系**: kuangketongxue@gmail.com**GitHub**: https://github.com/kuangketongxue

### 文件结构
```plaintext
personal-site/
├── index.html                  # 唯一页面（单页应用）
├── style.css                   # 所有样式（Warm Editorial 主题）
├── images/                     # 静态资源
│   └── achievements/           # 成就图库（5张）
├── CLAUDE.md                   # 本文件
└── DOMAIN_PLAN.md              # 域名购买计划

```

### 技术特点

- **零依赖**: 不依赖任何框架或构建工具
- **纯静态**: 单个 HTML + CSS 文件，直接部署
- **双语支持**: 中文/英文切换 (`data-lang` 属性)
- **双主题**: 深色/浅色模式 + 自动检测系统偏好
- **Warm Editorial 主题**: 奶油白底色 + 深棕文字 + 琥珀橙 accent (Claude 风格)
- **Netlify Forms**: 留言表单直接提交到 Netlify
- **响应式设计**: 移动端友好 + 汉堡菜单
- **动态内容**: GitHub API 实时拉取项目列表
- **CSS 动画**: 滚动渐入、打字机、鼠标跟随光效、统计数字计数器、技能熟练度进度条

### 主要区块

<lark-table rows="12" cols="3" header-row="true" column-widths="244,244,244">

  <lark-tr>
    <lark-td>
      区块
    </lark-td>
    <lark-td>
      ID
    </lark-td>
    <lark-td>
      说明
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Hero
    </lark-td>
    <lark-td>
      #home
    </lark-td>
    <lark-td>
      首屏 + 打字机效果
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      About
    </lark-td>
    <lark-td>
      #about
    </lark-td>
    <lark-td>
      自我介绍 + 统计数据
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Now
    </lark-td>
    <lark-td>
      #now
    </lark-td>
    <lark-td>
      当前在做什么（实时状态）
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Achievements
    </lark-td>
    <lark-td>
      #achievements
    </lark-td>
    <lark-td>
      成就展示 + 图片画廊
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Projects
    </lark-td>
    <lark-td>
      #projects
    </lark-td>
    <lark-td>
      项目展示 + GitHub 动态同步
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Skills
    </lark-td>
    <lark-td>
      #skills
    </lark-td>
    <lark-td>
      技能分类展示 + 熟练度进度条
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Timeline
    </lark-td>
    <lark-td>
      #timeline
    </lark-td>
    <lark-td>
      成长历程时间线
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Links
    </lark-td>
    <lark-td>
      #links
    </lark-td>
    <lark-td>
      社交平台链接
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Blog
    </lark-td>
    <lark-td>
      #blog
    </lark-td>
    <lark-td>
      文章列表（含标签和阅读时长）
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Contact
    </lark-td>
    <lark-td>
      #contact
    </lark-td>
    <lark-td>
      联系表单
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      CTA
    </lark-td>
    <lark-td>
      -
    </lark-td>
    <lark-td>
      行动召唤区块
    </lark-td>
  </lark-tr>
</lark-table>

### 部署方式

1. 访问 https://app.netlify.com/drop
1. 拖拽 `personal-site` 文件夹
1. 等待部署完成（约 1-2 分钟）
1. 获得 `xxx.netlify.app` 域名

### 自定义域名

见 `DOMAIN_PLAN.md`

**版本**: 2.5.0 (2026-05-25)

- 新增项目卡片：财富自由指南灯（FastAPI + SQLite + Canvas 仪式动画，已开源 GitHub）
- 产品项目统计：7+ → 8+

**版本**: 2.4.0 (2026-05-22)

- 新增项目卡片：朝廷 Web 控制台（Flask + 多 Agent 协作，5 API 路由，3 部门，2s 实时轮询）
- 产品项目统计：6+ → 7+
- Typing 效果新增：朝廷 Web 控制台 / Imperial Court

**版本**: 2.3.0 (2026-05-22)

- 新增项目卡片：个人知识库 Wiki（Karpathy 风格，10 主题索引，422KB 原文）
- 新增项目卡片：AI 自动化工作流（对话前读 wiki/特质、对话结束扫网站/沉淀经验、27+ 特质）
- 版本号从 v2.2.0 升至 v2.3.0

**版本**: 2.2.0 (2026-05-21)

- T11: 修复 GitHub 项目英文模式显示 Bug
- T12: 修复 CSS 变量和语法问题
- T13: 移除假评价区 + 添加"更多开源项目"展示
- T14: 博客添加展开/收起交互

**历史版本**: v1.0.3 ~ v2.1.0 (2026-05-21) — 网站从 0 到 1 构建，包含 Hero/About/Projects/Skills/Timeline/Blog/Contact 等全部区块，Warm Editorial 主题，双语支持，Netlify 部署

---

## site-README.md

> 来源：飞书文档 NcX0w1rLFiyFihk7d1Oc85Y6nwg

# 狂客同学 — 数字花园
> 985 大学生 · AI 技术实践者 · 内容创作者用第一性原理拆解问题，用 AI 工具构建产品

[Netlify Status](https://kuangketongxue.netlify.app)

### 简介

这是我的个人自我介绍网站，完全以 AI 辅助开发（Claude Code / Codex）构建。从 2026 年 5 月 20 日上线至今，持续迭代至 v2.2.0。

### 技术栈

- **零依赖**：纯静态 HTML + CSS + JavaScript，不依赖任何构建工具或框架
- **部署**：Netlify（拖拽部署），域名待定
- **功能**：双语切换（中/英）、双主题（深色/浅色）、GitHub API 动态项目同步、Netlify Forms 留言

### 快速开始
```bash
# 克隆
git clone https://github.com/kuangketongxue/personal-site.git

# 直接用浏览器打开
open index.html

# 或本地启动一个简单服务器
python3 -m http.server 8000

```

### 文件结构
```plaintext
personal-site/
├── index.html          # 主页面（单页应用）
├── style.css           # 样式表
├── CLAUDE.md           # AI 协作规则
├── DOMAIN_PLAN.md      # 域名购买计划
├── images/
│   └── achievements/   # 成就图库（5 张压缩图片，共 ~540KB）
└── package.json        # 元信息

```

### 主要区块

<lark-table rows="11" cols="3" header-row="true" column-widths="244,244,244">

  <lark-tr>
    <lark-td>
      区块
    </lark-td>
    <lark-td>
      ID
    </lark-td>
    <lark-td>
      说明
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Hero
    </lark-td>
    <lark-td>
      #home
    </lark-td>
    <lark-td>
      首屏 + 打字机效果
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      About
    </lark-td>
    <lark-td>
      #about
    </lark-td>
    <lark-td>
      自我介绍 + 统计数据 + 职业目标
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Now
    </lark-td>
    <lark-td>
      #now
    </lark-td>
    <lark-td>
      当前在做什么
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Achievements
    </lark-td>
    <lark-td>
      #achievements
    </lark-td>
    <lark-td>
      成就卡片 + 图片画廊
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Projects
    </lark-td>
    <lark-td>
      #projects
    </lark-td>
    <lark-td>
      6 个项目卡片（弹窗详情）+ GitHub 动态同步
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Skills
    </lark-td>
    <lark-td>
      #skills
    </lark-td>
    <lark-td>
      技能分类 + 熟练度进度条
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Timeline
    </lark-td>
    <lark-td>
      #timeline
    </lark-td>
    <lark-td>
      成长历程时间线
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Links
    </lark-td>
    <lark-td>
      #links
    </lark-td>
    <lark-td>
      社交平台链接
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Blog
    </lark-td>
    <lark-td>
      #blog
    </lark-td>
    <lark-td>
      文章列表（可展开/收起）
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Contact
    </lark-td>
    <lark-td>
      #contact
    </lark-td>
    <lark-td>
      联系表单（Netlify Forms）
    </lark-td>
  </lark-tr>
</lark-table>

### 版本历史

- **v2.5.0** — 新增「财富自由指南灯」项目卡片（FastAPI + SQLite + Canvas）
- **v2.2.0** — 全站优化：14 项改进（交互增强、SEO、可访问性、CSS 清理、博客折叠等）
- **v2.0.0** — 内容基于记忆全面重构（使命、职业目标、决策模型）
- **v1.0.0** — 初始版本，Warm Editorial 风格

### 联系

- 邮箱：kuangketongxue@gmail.com
- GitHub：[@kuangketongxue](https://github.com/kuangketongxue)

---

## site-index.html

> 来源：飞书文档 YAAtwXGgViSf1PkNrP5cjoGPnlc

（页面内容为 personal-site/index.html 的完整 HTML 源码，包含 Warm Editorial 主题 CSS 变量定义、JSON-LD 结构化数据、所有页面区块的 HTML 结构。详细内容见原文档。）
