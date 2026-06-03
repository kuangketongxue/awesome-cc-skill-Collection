---
name: feishu-未来可以复用经验v2
description: 从飞书同步的未来可以复用经验v2
metadata:
  type: reference
---

# 未来可以复用经验v2

> 来源：飞书文档 IEzldIOyMoQz0sxy4BCcP7t6ntb

## 工程类

### PowerShell 相关

- **PowerShell 不支持**`**&&**`：用分号 `;` 或者分行执行
- **PowerShell 中文目录静默失败**：用 `-Force` + `ForEach-Object` 逐条输出
- **PowerShell JSON 转义问题**：用 `@file.json` 或 `@file.md` 文件参数代替内联字符串

### lark-cli 相关

- **lark-cli docs 默认 v1 API**：优先加 `--api-version v2`
- **lark-cli 创建文档后内容为空**：用 `docs +update` 配合 `--markdown @file.md --mode overwrite` 写入内容
- **飞书 wiki 链接直接当 base-token 用会错**：先 `lark-cli drive +search` 提取真实 token
- **手动拼 lark-cli scope 列表容易错**：权限不足时用 `lark-cli auth login --recommend`
- **飞书 Base 命令缺 table-id 会错**：用 `lark-cli base +table-list --base-token "xxx"` 先查表列表

### Claude Code 配置

- **新增 skill 没加 permissions.allow 会找不到**：每加一个 skill 立即在 settings.local.json 添加 `"Skill(name)"`
- **hook 脚本先写配置后写代码会出问题**：先创建脚本 → `node -c` 验证语法 → 再配置到 settings
- **JSON 配置文件写**`**//**`**注释会报错**：JSON 不支持注释，用单独 .md 说明或用 JSON5

### 其他

- **Python 中文输出乱码**：始终加 `encoding='utf-8'`
- **Electron 启动残留进程**：启动前 `taskkill /F /IM electron.exe`
- **固定总结只输出表格不写入 memory 是错的**：表格输出后必须立即 Edit user_traits_unified.md，追加新特质并更新版本号
- **对话前未读取对应板块知识库是错的**：每次回答前先语义判断话题归属（考试/健身/阅读&赚钱），自动执行 lark-cli 读取对应 Base 最新数据

## 工作流类

### 新功能开发

`brainstorming` → `writing-plans` → `search-first` → 编码 → `verify`

### Bug 调试

`diagnose` → (卡壳时系统化分析) → `verify`

### 考试学习

`scan-material` → `feynman-explain` / `teach-me`

### 产品决策

`grill-me` → `product-lens` → `system-flash-plan`

### 飞书操作

`lark-unified`（统一入口，内部路由）

### 知识库清理

`neat-freak`

### Skill 元操作

`skill-creator`（唯一入口）

### 新任务接入

`feedback-loop`

