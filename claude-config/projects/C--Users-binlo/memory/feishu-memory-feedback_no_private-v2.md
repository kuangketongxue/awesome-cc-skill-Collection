---
name: feishu-memory-feedback_no_private-v2
description: 从飞书同步的memory-feedback_no_private v2
metadata:
  type: reference
---

# memory-feedback_no_private v2

> 来源：飞书文档 LZqMw8anniP34fkt09IclOasnLf

---

## name: feedback_no_private_in_open_sourcedescription: 凡是涉及开源到 GitHub 的操作，必须检查并排除所有隐私文件metadata:node_type: memorytype: feedbackoriginSessionId: e75c551b-cff0-4946-93e8-3fb429251fdf

开源到 GitHub 前，必须检查以下内容并排除所有隐私信息：

## 必须排除的文件类型

1. **AI 协作规则**：CLAUDE.md、AGENTS.md（含项目约定、路径、端口等内部信息）
1. **配置/计划**：DOMAIN_PLAN.md、.env.local、settings.json、credentials 等
1. **包信息**：package.json（可能含作者邮箱等个人信息）
1. **敏感数据**：含用户名、路径、端口映射、API Key 的任何文件
1. **本地记录**：notes/ 目录下的个人文档（如 interview-summary.md）
1. **用户评价/反馈**：含真实用户信息或内部反馈的文件

## 操作流程

1. `git status` 检查所有待提交文件
1. 逐文件判断是否包含隐私信息
1. 有隐私的文件：
	- 尚未 track：加入 `.gitignore`
	- 已 track：`git rm --cached <file>` + 添加到 `.gitignore`
1. 确保 `.gitignore` 中包含所有排除规则
1. `git status` 最终确认无隐私文件
1. 如隐私文件已被早期 commit 包含，应警告用户是否需 `git filter-branch` 彻底清除历史

**Why:** 用户明确说"不要把隐私开源到 GitHub"。CLAUDE.md 含本地路径、项目约束、端口等内部信息；DOMAIN_PLAN.md 含域名购买偏好和个人邮箱；package.json 含作者信息。**How to apply:** 任何 `git push` 到公开仓库前必须执行以上检查流程，不得遗漏。

