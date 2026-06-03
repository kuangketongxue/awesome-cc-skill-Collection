---
name: feishu-未来可复用经验
description: 从飞书同步的未来可复用经验
metadata:
  type: reference
---

# 未来可复用经验

> 来源：飞书文档 L6Eqd8IvDooadIxJDLZcCTAEnJb

# 未来可复用经验

---

## 避坑指南

### Claude Code 配置

<lark-table rows="4" cols="3" header-row="true" column-widths="244,244,244">

  <lark-tr>
    <lark-td>
      问题
    </lark-td>
    <lark-td>
      原因
    </lark-td>
    <lark-td>
      解决方案
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Node命令找不到
    </lark-td>
    <lark-td>
      PATH环境变量未包含Node安装目录
    </lark-td>
    <lark-td>
      在PowerShell中添加 `$env:PATH = "C:\Program Files\nodejs;C:\Users\binlo\AppData\Roaming\npm;$env:PATH"`
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      lark-cli权限问题
    </lark-td>
    <lark-td>
      strict mode限制bot模式
    </lark-td>
    <lark-td>
      使用用户模式而非bot模式
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      PowerShell JSON转义错误
    </lark-td>
    <lark-td>
      内联JSON在PowerShell中处理有问题
    </lark-td>
    <lark-td>
      使用文件参数方式：`--content "@file.md"` 或 `--json "@file.json"`
    </lark-td>
  </lark-tr>
</lark-table>

### 飞书多维表格操作

<lark-table rows="3" cols="2" header-row="true" column-widths="350,350">

  <lark-tr>
    <lark-td>
      问题
    </lark-td>
    <lark-td>
      解决方案
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      数据分散在视图中
    </lark-td>
    <lark-td>
      创建独立的文档而非依赖视图
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      lark-cli无法认证
    </lark-td>
    <lark-td>
      等待用户手动操作或使用浏览器直接操作
    </lark-td>
  </lark-tr>
</lark-table>

### lark-cli 使用规范

- **不要用** `npx --yes @virxact/opencli` 或 `npx --yes opencli`（npm上不存在，404）
- **要用** `/c/Users/binlo/AppData/Roaming/npm/lark-cli`
- `--markdown "@文件"` 参数必须用相对路径，不能用绝对路径

**读取文档**：`lark-cli docs +fetch --doc <token>`**更新文档**：`lark-cli docs +update --doc <token> --mode append --markdown "@相对路径文件.md"`

---

## 思维模型（每次回答必用）

<lark-table rows="11" cols="2" header-row="true" column-widths="350,350">

  <lark-tr>
    <lark-td>
      思维模型
    </lark-td>
    <lark-td>
      说明
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      亚里士多德第一性原理
    </lark-td>
    <lark-td>
      从最基本的事实出发，逐步推理
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      毛泽东矛盾分析法
    </lark-td>
    <lark-td>
      分析事物的主要矛盾和次要矛盾
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      麦肯锡七步法
    </lark-td>
    <lark-td>
      解决问题的七个步骤
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      MECE原则
    </lark-td>
    <lark-td>
      相互独立、完全穷尽
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      5Why分析
    </lark-td>
    <lark-td>
      连续问5个为什么，找到根本原因
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      黑格尔正反合三段论
    </lark-td>
    <lark-td>
      正题、反题、合题
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      德博诺六顶思考帽
    </lark-td>
    <lark-td>
      从不同角度思考问题
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      查理·芒格多元思维模型
    </lark-td>
    <lark-td>
      跨学科的思维工具
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      帕累托二八法则
    </lark-td>
    <lark-td>
      20%的投入产生80%的产出
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      艾森豪威尔矩阵
    </lark-td>
    <lark-td>
      重要紧急四象限
    </lark-td>
  </lark-tr>
</lark-table>

---

## 思维原则

### 没有免费午餐定律 — 人生取舍思维

**核心思想**：从计算机科学引申到人生哲学 — 任何一个解决方案如果想解决所有问题，就一定无法解决好所有问题。

**思维框架**：

1. 选择要"舍弃"什么
1. 反向思考：舍弃后要"得到"什么才能让取舍成立
1. 把注意力放在"得到"的部分，长期投入构建

**双清单体系**：

- **Rejection List（拒绝清单）**：列出所有让你不爽、不想要的东西
- **Construction List（建设清单）**：针对每个拒绝项，反向推导出要长期建设什么

**核心发现**：人生前30年绝大部分的问题和内耗，回归到Construction List的母问题都是——**多赚钱**

---

## 工作流

### 长期记忆系统工作流

**对话前流程（必读）**：

1. 读取个人信息知识库
1. 判断话题归属
1. 读取对应板块知识库
1. 基于真实数据回答

**对话后流程（必做）**：

1. 总结新特质并写入特质总结表
1. 主动询问是否沉淀可复用经验到对应板块

### 对话记录模板
```plaintext
# 对话记录

## 基本信息
- 日期：
- 时间：
- 会话标题：

## 上下文
- 场景/情况：
- 工作流/阶段：

## 用户指令
[用户原始指令]

## 对话摘要
[对话主要内容摘要]

## 特质总结
### 本次对话中体现的特质
1. [特质名称]
   - 表现：[具体表现]
   - 示例：[示例]

## 素材索引
- [ ] 相关文件：
- [ ] 参考资料：
- [ ] 其他资源：

## 后续行动
- [ ]

```

### 常用板块触发关键词

- **考试**：学习/题目/知识点/错题/模拟/语文/数学/英语/理综/高考/考试
- **阅读&赚钱**：阅读/原著/英语/赚钱/产品/变现/闲鱼/收入/定价/流量/用户/理财/支出/账单/债务/资产/财务
- **健身**：锻炼/跑步/力量/体重/健康/健身
- **个人信息**：特质/个人信息/经验/复用/总结

---

## Claude Code 核心概念

<lark-table rows="6" cols="2" header-row="true" column-widths="350,350">

  <lark-tr>
    <lark-td>
      概念
    </lark-td>
    <lark-td>
      说明
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Memory（记忆）
    </lark-td>
    <lark-td>
      项目特定记忆、用户特质记忆、长期记忆系统
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Custom Commands（自定义命令）
    </lark-td>
    <lark-td>
      把重复任务变成命令，提高效率
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      MCP Servers（模型上下文协议）
    </lark-td>
    <lark-td>
      扩展AI能力，连接外部工具和服务
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Sub-agents（子代理）
    </lark-td>
    <lark-td>
      拆解复杂任务，并行处理
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      Skills（技能）
    </lark-td>
    <lark-td>
      封装特定领域知识，可复用的工作流
    </lark-td>
  </lark-tr>
</lark-table>

---

## 工程纪律

- 先验证，后接受
- 结果导向
- 可追溯
- 长期可维护

---

## 沟通规则

- 不要说"不是…而是"
- 不要命令我而是给我谦虚的建议
- 不要规划我的生活
- 遵循第一性原理
- 不要自创概念
- 不要夸大事实
- 汇报结果用简单直白的语言说清楚做了什么、结果怎样；不要出现术语、技术实现细节和代码腔
- 尽一切可能先验证自己的工作
- 开始之前定义好完成标准
- 目标是不让我参与迭代过程，给出完成的、能用的成果

---

## 项目代码索引

### 已有项目

<lark-table rows="4" cols="5" header-row="true" column-widths="146,146,146,146,146">

  <lark-tr>
    <lark-td>
      项目名称
    </lark-td>
    <lark-td>
      状态
    </lark-td>
    <lark-td>
      功能
    </lark-td>
    <lark-td>
      技术栈
    </lark-td>
    <lark-td>
      备注
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      健身项目
    </lark-td>
    <lark-td>
      已完成倒计时器修复
    </lark-td>
    <lark-td>
      健身倒计时、计划管理
    </lark-td>
    <lark-td>
      Electron
    </lark-td>
    <lark-td>
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      cc-status-popup
    </lark-td>
    <lark-td>
      运行中
    </lark-td>
    <lark-td>
      电脑状态弹窗提醒
    </lark-td>
    <lark-td>
      Electron
    </lark-td>
    <lark-td>
      系统托盘图标、自动启动、休息提醒、眼保健操触发
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      外网工具一键部署
    </lark-td>
    <lark-td>
      已打包为EXE
    </lark-td>
    <lark-td>
      一键部署外网工具
    </lark-td>
    <lark-td>
      —
    </lark-td>
    <lark-td>
    </lark-td>
  </lark-tr>
</lark-table>

### 计划项目

#### 写书

<lark-table rows="4" cols="2" header-row="true" column-widths="350,350">

  <lark-tr>
    <lark-td>
      书名
    </lark-td>
    <lark-td>
      内容规划
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      《复读突围》
    </lark-td>
    <lark-td>
      心态篇、方法篇、考前篇、志愿篇、后记+网站
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      《现代工具词典》
    </lark-td>
    <lark-td>
      待规划
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      《全免费部署个人网站指南》
    </lark-td>
    <lark-td>
      待规划
    </lark-td>
  </lark-tr>
</lark-table>

**发布计划**：每月月底更新一篇文章，AI生成配图，参考意林排版。

#### 做软件

<lark-table rows="5" cols="2" header-row="true" column-widths="350,350">

  <lark-tr>
    <lark-td>
      项目名称
    </lark-td>
    <lark-td>
      功能描述
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      游戏《侦探帝国》
    </lark-td>
    <lark-td>
      参考：山河旅探，逆转裁判
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      高考志愿填报系统
    </lark-td>
    <lark-td>
      待规划
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      《KKagent 使用指南》网站
    </lark-td>
    <lark-td>
      新闻实况+工具下载+博客+个人agent+关于我+联系方式
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      高考智能管理系统
    </lark-td>
    <lark-td>
      输入学校安排表+独立计划自动生成规划表并执行
    </lark-td>
  </lark-tr>
</lark-table>

#### 开源项目

<lark-table rows="8" cols="2" header-row="true" column-widths="350,350">

  <lark-tr>
    <lark-td>
      项目名称
    </lark-td>
    <lark-td>
      优先级
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      请辩公众号文章更新提醒+蔡叔直播提醒
    </lark-td>
    <lark-td>
      —
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      口述写日记自动整理
    </lark-td>
    <lark-td>
      —
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      整理B站/YouTube收藏视频内容
    </lark-td>
    <lark-td>
      —
    </lark-td>
  </lark-tr>
  <lark-tr>
    <lark-td>
      c
