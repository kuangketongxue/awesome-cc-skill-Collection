---
name: feishu-memory-feedback_wechat-publish-v2
description: 从飞书同步的memory-feedback_wechat-publish v2
metadata:
  type: reference
---

# memory-feedback_wechat-publish v2

> 来源：飞书文档 XgEnw3ZTgiDTNEkH9gLcIe1Qn7e

---

## name: feedback_wechat-publish-workflowdescription: 微信公众号发布必须用两步法（先 md→HTML 再 API 发布），cover 必填，npx 子进程在 Windows 会卡死metadata:node_type: memorytype: feedbackoriginSessionId: 0bf60e27-4745-4d20-8e31-701319394f91

# 微信公众号文章发布工作流（两步法）

## 核心规则

**禁止一步到位**：`wechat-api.ts` 内部用 `spawnSync("npx", ...)` 调用 markdown 转换，在 Windows 上会永久卡死。必须分两步执行。

## 正确流程

### Step 1: Markdown → HTML
```bash
cd "$HOME/.claude/skills/baoyu-post-to-wechat/scripts"
bun md-to-wechat.ts <markdown文件路径> --theme default

```

输出 JSON 包含 `htmlPath`（临时 HTML 文件路径）和 `title`、`summary`。

### Step 2: HTML → 微信草稿箱
```bash
bun wechat-api.ts <htmlPath> --theme default --title "标题" --author "狂客同学" --cover <封面图路径>

```

- `--cover` **必填**，文章类型 `news` 需要封面图
- `--author` 不传则读 EXTEND.md 的 `default_author`（已配为「狂客同学」）
- 凭证自动从 `~/.baoyu-skills/.env` 读取

### 封面图要求

- 尺寸推荐 900×383 或 2.35:1 比例
- 格式 PNG/JPG
- 可用 Python PIL 快速生成纯色+标题封面

## 凭证与配置

<lark-table rows="3" cols="2" header-row="true" column-widths="350,350">

  <lark-tr>
    <lark-td>
      文件
    </lark-td>
    <lark-td>
      内容
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      `~/.baoyu-skills/.env`
    </lark-td>
    <lark-td>
      WECHAT_APP_ID + WECHAT_APP_SECRET
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      `~/.baoyu-skills/baoyu-post-to-wechat/EXTEND.md`
    </lark-td>
    <lark-td>
      主题、署名、评论等偏好
    </lark-td>
  </lark-tr>
</lark-table>

## 已踩坑

1. **npx 卡死**：Windows 上 `spawnSync("npx", ["-y", "bun", ...])` 会挂起 → 必须手动分两步
1. **无封面报错**：`No cover image` → 必须传 `--cover`
1. **IP 白名单**：首次使用需在微信公众平台添加服务器 IP 到白名单

**Why:** 一步法在 Windows 上必然卡死，两步法稳定可用。**How to apply:** 每次发布公众号文章都走这个流程，不要尝试直接 `bun wechat-api.ts <.md>`。

