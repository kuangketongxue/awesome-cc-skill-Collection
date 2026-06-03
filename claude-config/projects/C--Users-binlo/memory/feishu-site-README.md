---
name: feishu-site-README
description: 从飞书同步的site-README.md
metadata:
  type: reference
---

# site-README.md

> 来源：飞书文档 NcX0w1rLFiyFihk7d1Oc85Y6nwg

# 狂客同学 — 数字花园
> 985 大学生 · AI 技术实践者 · 内容创作者用第一性原理拆解问题，用 AI 工具构建产品

<image token="" width="100" height="100" align="center"/>

[Netlify Status](https://kuangketongxue.netlify.app)

## 简介

这是我的个人自我介绍网站，完全以 AI 辅助开发（Claude Code / Codex）构建。从 2026 年 5 月 20 日上线至今，持续迭代至 v2.2.0。

## 技术栈

- **零依赖**：纯静态 HTML + CSS + JavaScript，不依赖任何构建工具或框架
- **部署**：Netlify（拖拽部署），域名待定
- **功能**：双语切换（中/英）、双主题（深色/浅色）、GitHub API 动态项目同步、Netlify Forms 留言

## 快速开始
```bash
# 克隆
git clone https://github.com/kuangketongxue/personal-site.git

# 直接用浏览器打开
open index.html

# 或本地启动一个简单服务器
python3 -m http.server 8000

```

## 文件结构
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

## 主要区块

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

## 版本历史

- **v2.2.0** — 全站优化：14 项改进（交互增强、SEO、可访问性、CSS 清理、博客折叠等）
- **v2.0.0** — 内容基于记忆全面重构（使命、职业目标、决策模型）
- **v1.0.0** — 初始版本，Warm Editorial 风格

## 联系

- 邮箱：kuangketongxue@gmail.com
- GitHub：[@kuangketongxue](https://github.com/kuangketongxue)

