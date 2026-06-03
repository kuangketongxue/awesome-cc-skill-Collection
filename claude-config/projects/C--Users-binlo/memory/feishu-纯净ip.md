---
name: feishu-纯净ip
description: 从飞书同步的纯净IP
metadata:
  type: reference
---

# 纯净IP

> 来源：飞书文档 TqZ4wACEtiQjvhk3CT7c0Mrrn4J

<callout emoji="wave" background-color="light-orange" border-color="light-orange">

** **本教程需配合 [[](https%3A%2F%2Fai.feishu.cn%2Fwiki%2FJdXfw3pk2iDkLqkNvvNcyPU4nWb%23share-ZEPRdfTh7ocm6yxfYFrcA0ttnog)[**视频演示**](https%3A%2F%2Fai.feishu.cn%2Fwiki%2FJdXfw3pk2iDkLqkNvvNcyPU4nWb%23share-ZEPRdfTh7ocm6yxfYFrcA0ttnog)[]](https%3A%2F%2Fai.feishu.cn%2Fwiki%2FJdXfw3pk2iDkLqkNvvNcyPU4nWb%23share-ZEPRdfTh7ocm6yxfYFrcA0ttnog) 食用效果最佳。

视频负责教你“怎么点”，教程负责告诉你“为什么要这么点”以及“用什么工具”。
</callout>

# 纯净ip有什么用

1. gpt、gemini、claude随便用，不会封
1. tiktok、Facebook、ins随便刷，可以用来运营账号店铺赚钱
1. 基本所有国外的网站，你都能上，因为你是“本地人”

## 🚀 30s看懂“纯净IP”

### 什么是纯净IP？（秒懂比喻）

- **普通机场IP（机房IP）**：就像是“公共大巴”。成千上万的人挤在一辆车上，贴着显眼的商业标签。TikTok、亚马逊这些平台的“安检员”一眼就能认出来，容易全车被拦。
- **纯净住宅IP**：就像是当地居民的“私人通行证”**，或者是一套量身定制的**“本地西装”。你是直接使用美国 Verizon 或 AT&T 这种家庭宽带上网，平台会把你当成真实的当地老百姓，让你完美混入其中，不被封号。

### 三种核心类型

1. **静态住宅IP**：地址固定不变。适合**精心养号**（如 TikTok 大号、美区 PayPal、亚马逊店铺）。
1. **动态住宅IP**：地址会变动，按流量计费。适合“打游击”（如批量注册账号、爬虫采集、Web3 撸空投）。
1. **双 ISP 原生IP**：**👑 顶配版**。在数据库里怎么查都是家庭宽带，风险分极低，最稳但最贵。

---

## 🛠 第一部分：准备工作（缺一不可）

想要用好纯净IP，你必须先准备好“基础设施”：

### 手机端（iOS）

- **软件**：必须用 **Shadowrocket（小火箭）**。
- **账号**：国内下不了，需要外区 Apple ID。
	- *小白捷径：* 搞不定注册的，可以直接去 **99BIOS** 或 **银河录像局** 这种平台买个已购小火箭的成品号，省事。

### PC端（电脑）

- **软件**：推荐使用 **指纹浏览器**（如 **AdsPower** 或 **HubStudio**）。
	- *作用：* 普通浏览器会暴露你的电脑特征，指纹浏览器能伪造出一台全新的电脑环境（时区、字体、内核），配合纯净IP实现“多账号隔离”，防止连坐封号。

### 核心工具：第一层代理（梯子）

- **为什么需要它？**
	- 大多数住宅 IP 使用 SOCKS5 协议，**不加密**。直接连会被国内防火墙（GFW）拦截。
	- 你需要一个普通的机场节点作为“中转站”（跳板），帮你在加密隧道里传输数据。

---

## 🔍 第二部分：检测篇——验货防坑

拿到 IP 别急着上号，先做体检。

- **常用检测站**：
	1. **ipinfo.io**：看 **ASN/ISP** 一栏。必须显示为当地电信运营商（如 Comcast, AT&T），如果显示 Google Cloud 或 Alibaba，那就是假货。
	1. **scamalytics.com**：看 **Fraud Score（欺诈分）**。分数越低越好（0-30分算合格），分数太高说明这IP以前干过坏事。
	1. **ping0.cc**：综合检测伪装度。

---

## 📱 第三部分：手机端配置实操（Shadowrocket）

这里使用 **“链式代理”** 技术：**你的手机 -> 机场节点（加密中转） -> 住宅IP（落地）**。

1. **添加住宅IP**：
	- 打开小火箭，点击右上角 `+`。
	- 类型选 `Socks5`。
	- 填入商家给你的地址、端口、账号、密码，点击保存。
1. **设置“跳板”**：
	- 在首页列表，找到刚才添加的那个 **住宅IP**，点击右边的 **(i)** 叹号。
	- 向下滑，点击 **“代理通过” (Proxy Through)**。
	- **关键一步**：在弹出的列表里，选一个**速度快**的普通机场节点（比如香港或美国节点）。
1. **启动**：
	- 回到首页，开启小火箭开关。
	- 此时你的网速由机场节点决定，而你的身份由住宅IP决定。

---

## 💻 第四部分：PC端配置实操（指纹浏览器）

如果你做电商或批量注册，一定要用电脑操作。以 **AdsPower** 为例：

1. **开启本地代理**：
	- 先在电脑上打开你的梯子软件（如 Clash Verge），并开启 **“全局模式”** 或 **“TUN模式”**，确保电脑能翻墙。
1. **新建环境**：
	- 打开 AdsPower，点击“新建浏览器”。
1. **配置IP**：
	- 在“代理配置”一栏，选择 `SOCKS5`。
	- 填入住宅IP的信息（地址、端口、账号、密码）。
1. **检测连接**：
	- 点击右侧的“检查代理”。如果显示绿色的连接成功和IP地址，说明配置无误。
1. **启动浏览器**：
	- 点击打开，你将获得一个完全独立的、纯净的浏览器环境。

---

## 💡 第五部分：实战案例与成本建议

### 案例：如何批量注册 Gmail / ChatGPT？

**公式：指纹浏览器 + 纯净静态住宅IP + 海外接码平台**

1. **环境隔离**：在 AdsPower 里开5个窗口，分别配置5个不同的住宅IP。
1. **模拟真人**：浏览器语言和时区要和IP所在地一致（指纹浏览器通常会自动匹配）。
1. **接码**：注册遇到手机验证时，去接码平台（如 SMS-Activate）买对应的实体卡号码接收验证码。

*这样注册下来的号，不仅不容易死，权重还高。*

### 避坑与成本参考

- **个人养号/海淘**：买 **30-60元/月** 的零售静态住宅IP（ISP）就够用了。
- **企业运营/直播**：建议买 **299-399元/月** 的独享原生家宽 VPS。虽然贵，但它是独立的服务器，不会因为邻居乱搞而封你的号。
- **切记**：**不要用免费的住宅IP！** 免费的往往是黑客抓的“肉鸡”，用了等于自杀。

---

通过这套流程，你已经掌握了跨境网络环境搭建的核心技术。无论是从手机还是电脑，你都是一个安全的“本地人”了！

### 🧰 附录：纯净 IP 实战必备工具箱（锦成、Redman 严选）

以下工具均经过实测，配合本教程使用效果更佳。

#### 纯净住宅 IP 资源（核心）

- **AAit (美国 100% 纯净住宅 IP)**：性价比高，适合长期养号。
	- 👉 https://www.google.com/url?sa=E&q=https%3A%2F%2Fwww.aait.io%2F%3Faff%3DJPCFIKQD
- **IPFoxy (不同价位住宅 IP)**：适合需要多种选择的用户。
	- 👉 [点击直达](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fbit.ly%252F3ZYbJo9)
- **Vircs (美国高质量多 IP 住宅 VPS)**：进阶用户，适合搭建自己的独立节点。
	- 👉 [点击直达](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fwww.vircs.com%252Fwelcome%253Fvcd%253D0d7d43de)

#### 账号注册基础设施

- **小火箭/美区 Apple ID 成品号**：无需自己折腾注册，直接买现成的。
	- 👉 [点击直达](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fnf.video%252FRWN3k) (优惠码：`redman2024`)——<text bgcolor="light-yellow">**不推荐去买，40有点贵，之前宝贝云里可以直接白嫖免费的美国苹果账号**</text>
- **国外手机号接码平台**：注册 TikTok、Google、ChatGPT 必备，解决收不到验证码问题。
	- 👉 [性价比首选](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fbit.ly%252F3yMhHgq)
	- 👉 [高质量成功率高](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fdaisysms.com%252Fr%252FoxKoQyAa)
- **Gmail/TikTok/ChatGPT 成品号**：不想自己注册，直接买号上手运营。
	- 👉 [点击直达](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fnf.video%252FRWN3k) (优惠码：`redman2024`)

#### 环境隔离与指纹浏览器（PC 端必备）

- **AdsPower 指纹浏览器 (最强推荐)**：行业标杆，多账号防关联神器。
	- 👉 [点击直达](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fshare.adspower.net%252Fredman) (9折优惠码：`redman`)
- **比特指纹浏览器**：新用户福利多，免费送 10 个环境。
	- 👉 [点击直达](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fwww.bitbrowser.cn%252F%253Fcode%253Db5b943)

#### 跨境支付与金融（出金/入金）

- **虚拟信用卡 (WildCard)**：解决 ChatGPT Plus、Midjourney 等海外订阅充值，支持支付宝。
	- 👉 [点击直达](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fbit.ly%252F4aId3NY) (9折优惠码：`redman2024`)
- **Wise (跨境汇款神器)**：拥有 600 美金免费汇款额度，跨境人必备电子钱包。
	- 👉 [点击直达](https%3A%2F%2Fwww.google.com%2Furl%3Fsa%3DE%26q%3Dhttps%253A%252F%252Fwise.com%252Finvite%252Fdic%252Fliangt117)

#### 更多视频教程指引

- 📺 *