---
name: traits-workflow
description: 用户工作习惯：每次对话前看特质/经验，对话后记录新内容
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 308a9ebb-eae4-4016-8699-543cfab87ff2
---

## 核心要求

**每次对话前**：自动加载并阅读所有特质、经验、wiki
**每次对话后**：把本次对话产生的新特质、新经验真实记录到 memory/

---

## 实现方式

### 自动加载
- CLAUDE.md 中定义了会话结束规则
- MEMORY.md 作为索引文件，每次会话自动加载

### 记忆写入格式
```markdown
---
name: <kebab-case-slug>
description: <一句话描述>
metadata:
  type: feedback | project | reference | user
---

<内容>

**Why:** <为什么记录>
**How to apply:** <怎么用>
```

### 记忆结构
```
~/.claude/projects/C--Users-binlo/memory/
├── MEMORY.md                    # 索引（自动加载）
├── claude-login-backup.md       # 登录备份规则
├── traits-*.md                  # 用户特质/偏好
├── experience-*.md              # 踩坑经验
├── project-*.md                 # 项目状态
└── reference-*.md               # 外部资源链接
```

---

**Why:** 用户希望建立持久化的记忆系统，让 Claude 在每次对话中保持一致性
**How to apply:** 严格遵守会话结束规则，主动记录新产生的特质和经验
