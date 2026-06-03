---
name: feishu-experience
description: 从飞书同步的未来可复用经验（2026-05-17）
metadata:
  type: feedback
  originSessionId: 66819837-0474-4085-8442-3b44d93e48f4
---

# 未来可复用经验

> 来源：飞书文档 L6Eqd8IvDooadIxJDLZcCTAEnJb
> 同步时间：2026-06-03

## 避坑指南

### Claude Code 配置
| 问题 | 解决方案 |
|------|----------|
| Node命令找不到 | 添加 PATH 环境变量 |
| lark-cli权限问题 | 使用用户模式而非bot模式 |
| PowerShell JSON转义错误 | 使用文件参数方式 `--content "@file.md"` |

### lark-cli 使用规范
- **不要用** `npx --yes @virxact/opencli`
- **要用** `/c/Users/binlo/AppData/Roaming/npm/lark-cli`
- `--markdown "@文件"` 参数必须用相对路径

## 思维模型（每次回答必用）

| 思维模型 | 说明 |
|----------|------|
| 亚里士多德第一性原理 | 从最基本的事实出发，逐步推理 |
| 毛泽东矛盾分析法 | 分析事物的主要矛盾和次要矛盾 |
| 麦肯锡七步法 | 解决问题的七个步骤 |
| MECE原则 | 相互独立、完全穷尽 |
| 5Why分析 | 连续问5个为什么，找到根本原因 |
| 黑格尔正反合三段论 | 正题、反题、合题 |
| 德博诺六顶思考帽 | 从不同角度思考问题 |
| 查理·芒格多元思维模型 | 跨学科的思维工具 |
| 帕累托二八法则 | 20%的投入产生80%的产出 |
| 艾森豪威尔矩阵 | 重要紧急四象限 |

## 思维原则

### 没有免费午餐定律 — 人生取舍思维
1. 选择要"舍弃"什么
2. 反向思考：舍弃后要"得到"什么
3. 双清单体系：Rejection List + Construction List
4. **核心发现**：人生前30年绝大部分问题回归到——**多赚钱**

## 沟通规则

- 不要说"不是…而是"
- 不要命令我而是给我谦虚的建议
- 不要规划我的生活
- 遵循第一性原理
- 不要自创概念
- 不要夸大事实
- 汇报结果用简单直白的语言
- 尽一切可能先验证自己的工作
- 开始之前定义好完成标准
- 目标是给出完成的、能用的成果

## 已有项目

| 项目 | 状态 | 技术栈 |
|------|------|--------|
| 健身项目 | 已完成倒计时器修复 | Electron |
| cc-status-popup | 运行中 | Electron |
| 外网工具一键部署 | 已打包为EXE | — |

## 计划项目

### 写书
- 《复读突围》
- 《现代工具词典》
- 《全免费部署个人网站指南》

### 做软件
- 游戏《侦探帝国》（参考：山河旅探，逆转裁判）
- 高考志愿填报系统
- KKagent 使用指南网站
- 高考智能管理系统

### 开源项目
- crazy-reader（aim-reader核心功能复刻）— 优先级高
- 口述写日记自动整理
- 整理B站/YouTube收藏视频内容

### 制作漫剧
- 《全世界只有你会用AI》
- 《古代人是怎么运动的》
- 《让人感动的美图真实化》等

## 财富自由指南灯

**核心思想**：把记账重构为「购买自由天数」

**数学模型**：
```
avg_daily_expense = total_expense / tracking_days
net_savings = total_income - total_expense
freedom_days_bought = floor(net_savings / avg_daily_expense)
```

**技术架构**：FastAPI + SQLite + Canvas
