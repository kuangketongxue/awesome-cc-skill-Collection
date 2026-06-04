---
name: feishu-backup-manifest
description: 飞书备份完整清单（2026-06-04 更新）
metadata: 
  node_type: memory
  type: reference
  originSessionId: 87867860-7534-4a75-a1df-692d88e2b152
---

# 飞书备份完整清单

> 更新时间：2026-06-04
> 飞书备份文件夹：https://my.feishu.cn/drive/folder/EbAzfmOUYl41g6dSRSDc2Az9nlf

---

## 📁 文件夹结构

```
EbAzfmOUYl41g6dSRSDc2Az9nlf/
├── 文档备份/     (RGmFf8kKcllw7hdUjICciG7xnzg) — 5个核心文档
├── 表格备份/     (Wknaf5AIrlRIgsdSONOcRHHsnWf) — 3个多维表格
└── *.tar.gz      — 自动备份（保留最新10个）
```

---

## 📊 总览

| 类型 | 数量 | 位置 |
|------|------|------|
| tar.gz 自动备份 | 3个本地 + 飞书若干 | 根目录 |
| DOCX 文档 | 5个 | "文档备份"子目录 |
| BITABLE 多维表格 | 3个 | "表格备份"子目录 |
| wiki内嵌表格 | 4个 | 独立存在（无法移动） |

---

## ✅ DOCX 文档（5个）

| 文档 | 飞书Token | 位置 |
|------|-----------|------|
| 特质总结表 | DsYZdFeVsolMajxAfQncViyaneO | 文档备份 |
| 未来可以复用经验v2 | IEzldIOyMoQz0sxy4BCcP7t6ntb | 文档备份 |
| 需求 | BsaldsJIgohObcxX9TRcrNuNn3c | 文档备份 |
| 我的个人信息v2 | DnuudssasoUocFxg60ccNvs0n1b | 文档备份 |
| 用户特质画像150条 | QcUAwhMlsiawKpke3uwc80Yfn4e | 文档备份 |

---

## ✅ BITABLE 多维表格（3个）

| 飞书名称 | Base Token | 本地备份 |
|----------|-----------|---------|
| 【健身】 | LN8zbJJujajX7js9zNmcEk3sncg | base3.md |
| 【理财】人生管理系统 | ShnWbRi11a7Ge4sCMEEcGoaRnuz | base4.md |
| 浪前KPI总览 | MHj5bGRhOaOairsGEEdcz4BSnkv | — |

## ⚠️ wiki内嵌表格（4个，无法移动）

| 飞书名称 | Base Token | 本地备份 |
|----------|-----------|---------|
| 阅读&赚钱 | TnTpb4IpzaA1xxsH48ucdYW7nDc | base1.md |
| 高考 | DcJzbLadCaGbGws2ZekchGHhnVe | base2.md |
| 阅读&赚钱(副本) | OYnHwm9FMi3GmOkhhywcnprDndd | — |
| 高考(副本) | NO0IwcUKFis5L2kOyMDcHOd1nId | — |

---

## 📝 备份配置

- **备份脚本**：`~/.claude/backup-to-feishu.sh`
- **恢复脚本**：`~/.claude/restore-from-feishu.sh`
- **恢复指南**：`Desktop/RECOVERY-GUIDE.md`
- **定时任务**：`ClaudeCode-DailyBackup`，每天 12:00
- **manifest**：`~/.claude/backups/feishu/backup-manifest.json`
- **保留**：最新 10 个备份
- **备份内容**：`.claude/`（含memory/sessions/skills/plugins）+ `.learnings/` + `Desktop/wiki/` + `RECOVERY-GUIDE.md`

---

## 🛡️ 恢复场景

| 场景 | 恢复方式 | 时间 |
|------|---------|------|
| .claude 误删 | `bash restore-from-feishu.sh latest` | 5分钟 |
| 用户目录丢失 | 飞书下载tar.gz → 解压 | 15分钟 |
| 只丢 memory | 从tar.gz提取 | 2分钟 |

---

## 🔗 链接

- [备份根目录](https://my.feishu.cn/drive/folder/EbAzfmOUYl41g6dSRSDc2Az9nlf)
- [文档备份](https://my.feishu.cn/drive/folder/RGmFf8kKcllw7hdUjICciG7xnzg)
- [表格备份](https://my.feishu.cn/drive/folder/Wknaf5AIrlRIgsdSONOcRHHsnWf)
