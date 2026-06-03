---
name: feishu-site-rules
description: 从飞书同步的site-CLAUDE.md
metadata:
  type: feedback
---

# site-CLAUDE.md

> 来源：飞书文档 OGGbw54Cjivi5bkj1TQcCCnunre

# CLAUDE.md — Personal Site

## 项目概述

个人自我介绍网站，纯静态 HTML/CSS/JS，部署到 Netlify。

**作者**: 狂客同学 (kuangketongxue)**联系**: kuangketongxue@gmail.com**GitHub**: https://github.com/kuangketongxue

## 文件结构
```plaintext
personal-site/
├── index.html                  # 唯一页面（单页应用）
├── style.css                   # 所有样式（Warm Editorial 主题）
├── images/                     # 静态资源
│   └── achievements/           # 成就图库（5张）
├── CLAUDE.md                   # 本文件
└── DOMAIN_PLAN.md              # 域名购买计划

```

## 技术特点

- **零依赖**: 不依赖任何框架或构建工具
- **纯静态**: 单个 HTML + CSS 文件，直接部署
- **双语支持**: 中文/英文切换 (`data-lang` 属性)
- **双主题**: 深色/浅色模式 + 自动检测系统偏好
- **Warm Editorial 主题**: 奶油白底色 + 深棕文字 + 琥珀橙 accent (Claude 风格)
- **Netlify Forms**: 留言表单直接提交到 Netlify
- **响应式设计**: 移动端友好 + 汉堡菜单
- **动态内容**: GitHub API 实时拉取项目列表
- **CSS 动画**: 滚动渐入、打字机、鼠标跟随光效、统计数字计数器、技能熟练度进度条

## 主要区块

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

## 部署方式

1. 访问 https://app.netlify.com/drop
1. 拖拽 `personal-site` 文件夹
1. 等待部署完成（约 1-2 分钟）
1. 获得 `xxx.netlify.app` 域名

## 自定义域名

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
