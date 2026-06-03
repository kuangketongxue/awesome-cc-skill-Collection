---
name: feishu-AIGC-Weekly-89
description: 从飞书同步的AIGC Weekly 89
metadata:
  type: reference
---

# AIGC Weekly 89

> 来源：飞书文档 HdfhwCB7pixUATkAhr5cKDIdncb

> 🔗 原文链接： [https://quail.ink/op7418/p/aigc-wee...](https%3A%2F%2Fquail.ink%2Fop7418%2Fp%2Faigc-weekly-89)
>
> ⏰发布时间：2024-09-23 

## 上周精选 ✦

### [Open AI 发布 o1 推理模型](https%3A%2F%2Fopenai.com%2Findex%2Fintroducing-openai-o1-preview%2F)

这两周最大的新闻就是 OpenAI o1 模型了，不过热度下降很快，模型能力和普通人的需求脱节了，大部分人没有用这类的模型的需求，也没办法提出好问题来测试。

Sam 自己也说目前的 o1 所处的位置可能类似 GPT-2 的时期，只是开了个好头，证明了这条路是可以走通的。

o1 通过复杂的任务推理，解决比以前的科学、编码和数学模型更难的问题。模型在物理、化学和生物学方面表现与博士生类似。一共两个模型 OpenAI o1-mini 和 o1-preview。

在国际数学奥林匹克（IMO）资格考试中，GPT-4o 只正确解决了 13% 的问题，而推理模型的得分为 83%。他们的编码能力在 Codeforces 竞赛中达到了第 89 个百分点。

就是做个记录，就不复读公告和技术报告内容了，这两周都被发烂了，估计都看过了。

<image token="MhFlb2W5ToUAK8xbTKgc6XYVnLb" width="1200" height="675"/>

### [阿里开源 Qwen2.5 系列一堆模型](https%3A%2F%2Fqwenlm.github.io%2Fblog%2Fqwen2.5%2F)

为了云栖大会发货准备的弹药非常充足，Qwen 2.5 把主要类型模型和大小全部都覆盖到了。

Qwen2.5: 0.5B, 1.5B, 3B, 7B, 14B, 32B, 以及72B;

Qwen2.5-Coder: 1.5B, 7B, 即将推出的32B;

Qwen2.5-Math: 1.5B, 7B, 以及72B；

Qwen-Plus，Qwen-Turbo，Qwen-VL-Max 的 API。

**主要升级内容：**

Qwen2.5 获得了显著更多的知识，在编程能力和数学能力有大幅提升。

在指令执行、生成长文本、理解结构化数据以及生成结构化输出方面有显著改进。

对各种system prompt更具适应性，增强了角色扮演实现和聊天机器人的条件设置功能。

Qwen2.5-Coder 使即使较小的编程专用模型也能在编程评估基准测试中表现出媲美大型语言模型的竞争力。

Qwen2.5-Math 支持 中文 和 英文，并整合了多种推理方法，包括CoT、PoT和 TIR。

<image token="YaNjbo4B0oLYcXxkpgOclRmZnTf" width="1920" height="1080"/>

### [Moshi：可以进行实时语音对话的文本语音模型](https%3A%2F%2Fhuggingface.co%2Fkyutai%2Fmoshiko-pytorch-bf16)

Kyutai 开源 Moshi，一个可以进行实时语音对话的文本语音模型。期待类似的开源中文实时语音模型。而且发了 [技术报告 ](https%3A%2F%2Fkyutai.org%2FMoshi.pdf)，里面有一些实现细节。

- 采用多流架构，能够同时处理用户和系统的语音输入，并生成相应的语音输出。
- 的理论延迟为160ms，实际为200ms，远低于自然对话中的几秒钟延迟。
- 能够同时处理语音和文本信息，支持复杂的对话动态，包括同时说话和打断。
- 支持实时流式推理，能够在生成语音的同时进行语音识别和文本到语音的转换。

<image token="WjeObu3JJo1TmaxEoGvcekS2noh" width="2048" height="1163"/>

### [Mistral AI 开源 Pixtral 12B 多模态 LLM](https%3A%2F%2Fmistral.ai%2Fnews%2Fpixtral-12b%2F)

试了一下对图像的理解很好，中文能力也还可以，这个模型大小也合适，可以用来做很多本地的图片任务了。

- Mistral Nemo 12B 的直接替代品
- 从头开始训练的新型 400M 参数视觉编码器
- 搭配基于 Mistral Nemo 的 12B 多模态解码器
- 能处理可变的图像尺寸和纵横比
- 支持128k上下文窗口中的多个图像

模型下载：https://huggingface.co/mistralai/Pixtral-12B-2409

在线体验：https://t.co/U1ZPywdTj5

<image token="T1IHbSKbqo4XeXxlXxVcwbEwnZf" width="1587" height="584"/>

### [Runway 发布视频转视频功能](https%3A%2F%2Fx.com%2Frunwayml%2Fstatus%2F1834711758335779300)

目前视频生成模型在人物精细动作以及场景一致性保持方面的问题还很大，短期看不到结局的希望。

Runway这种视频转视频就变成一个很好的过渡方案，低成本的道具加表演，很容易就可以增加特效或者局部改变内容，甚至转变风格。

提示词响应精确，稳定性很高。不止可以换风格，还可以换氛围，甚至加特效。

你可以直接改变一段视频的天气、季节、甚至地理风貌。也可以把视频变成 2D 插画、粘土风格、3D 游戏建模。

这里有我的 [测试视频 ](https%3A%2F%2Fx.com%2Fop7418%2Fstatus%2F1834842366034784603)。

<image token="KzxSb3gJdoF0pFx0mB0ctLLEneb" width="2048" height="1131"/>

## 其他动态 ✦

- AI 生成前端代码工具 V0 现在支持 [从外部 API 获取数据 ](https%3A%2F%2Fx.com%2Fv0%2Fstatus%2F1837558595808088149)，v0 Premium 用户可以直接把生成的页面发布到自定义的子域名。
- 可灵 [更新 1.5 模型 ](https%3A%2F%2Fklingai.kuaishou.com%2Frelease-notes)，画质及提示词理解能力大幅提升，1.0 增加运动笔刷功能。
- 即梦上线 [基于 Loopy 的对口型功能 ](https%3A%2F%2Fjimeng.jianying.com%2Fai-tool%2Fvideo%2Fgenerate)，非常强，但是跟 Heygen 还有差距。
- Luma 成为首个 [完全开放 API 能力 ](https%3A%2F%2Flumalabs.ai%2Fdream-machine%2Fapi)的 DiT 视频模型，同时发布了对应的 [官方 Comfyui 插件 ](https%3A%2F%2Fgithub.com%2Flumalabs%2FComfyUI-LumaAI-API%3Ftab%3Dreadme-ov-file)。
- 谷歌给 youtube 创作者中心 [增加了几个 AI 能力 ](https%3A%2F%2Fdeepmind.google%2Fdiscover%2Fblog%2Fempowering-youtube-creators-with-generative-ai%2F)，Veo 模型将YouTube Shorts 生成视频背景，Inspiration 功能可以帮助创作者生成视频标题、缩略图和大纲，自动配音可以自动将创作者视频转换为其他的语言。
- 阿里发布 [通义万相视频生成模型 ](https%3A%2F%2Ftongyi.aliyun.com%2Fwanxiang%2F)，支持文生视频和图生视频，特别优化了中式元素的概念理解与生成表现力。
- 单图 ID 保持项目 [PuLID 已经开始支持 FLUX ](https%3A%2F%2Fhuggingface.co%2Fspaces%2Fyanze%2FPuLID-FLUX)。
- [Adobe 发布视频生成模型 ](https%3A%2F%2Fblog.adobe.com%2Fen%2Fpublish%2F2024%2F09%2F11%2Fbringing-gen-ai-to-video-adobe-firefly-video-model-coming-soon)，Firefly Video 将会在几个月内公开测试。
- Vidu 视频生成模型 [发布原生 ID 保持功能 ](https%3A%2F%2Fwww.vidu.studio%2Fcreate%2Fimg2video)，支持上传任意主体图片，生成与主体保持一致的视频。
- FLUX 现在已经可以 [训练概念滑块 Lora 了 ](https%3A%2F%2Fgithub.com%2Frohitgandikota%2Fsliders)，可以通过概念滑块对生成的图片实现更细力度的控制。
- Tripo 发布 [2.0 3D 模型生成模型 ](https%3A%2F%2Fx.com%2Ftripoai%2Fstatus%2F1836790302876524615)，能够生成前所未有的形状和纹理质量，具有卓越的结构精度和丰富的细节。

## 产品推荐 ✦

### [AI助手：多模型思维链及模型竞技场](https%3A%2F%2Fbot.360.com%2F)

AI 助手用了多个国内顶尖模型整合了一个思维链功能，继续发挥单挑不过就群殴的优势。

你现在可以选择三个模型分别作为专家、反思者和总结者三个步骤对一个问题进行答复。

即使第一个专家模型回答有问题或者不完善，后面的反思者和总结者也可以纠正问题给出正确答案。

这个功能上了之后模型幻觉和错误问题可以得到很大的抑制，同时回答的质量也会大幅提高。

涉及逻辑推理问题的正确率虽然没有刚发布的 O1好，但是要比 4O 高非常多。

另外他们还推出了国内模型版本的 LLM 模型竞技场，可以用多种方式对国内主流 LLM 进行测试。

<image token="TIPTb3OJRoLfjUxbWOic9wHQnve" width="2048" height="1152"/>

### [Void ：开源的 Cursor](https%3A%2F%2Fvoideditor.com%2F)

支持跟Cursor一样的功能比如Tab补全代码，Ctrl + K编辑选中内容。支持用 AI 搜索代码库，支持编辑和查看底层提示。

可以使用任何本地的 LLM 驱动，也可以使用Claude、GPT 或 Gemini 的 API，不会留存你的数据。

<image token="G7KTbwg7FoF0CExeubpc9YjMnGc" width="2048" height="1152"/>

### [Genspark AI 搜索推出 Autopilot Agent 异步 AI 智能体](https%3A%2F%2Fmainfunc.ai%2Fblog%2Fgenspark_autopilot_agent)

Genspark AI 搜索推出 Autopilot Agent 异步 AI 智能体。可以处理复杂的研究、交叉检查、数据收集和其他耗时的任务。对一些需要复杂推理或者核查的事实性问题查询非常有帮助。

<image token="VknNbmZzMounEXxv5bNcZpzKn6b" width="2048" height="1152"/>

### [NotebookLM：为长内容生成对谈播客](https%3A%2F%2Fnotebooklm.google.com%2Fnotebook)

Google 的 NotebookLM 现在可以将多个长文内容总结整理之后再生成对谈播客帮助理解和学习。

生成的播客对话非常的自然和流畅比其他专门做的语言模型效果都好很多。

配合 HeyGen 的虚拟人生成，直接就可以 [搞定视频内容 ](https%3A%2F%2Fx.com%2Fop7418%2Fstatus%2F1836376761396814128)，还可以保证人物 ID 一致。

<image token="PQ3EbqRrGoFTSbxaDGGcmz7cnBg" width="2048" height="1152"/>

### [FiveThirtyNine：自动化概率预测 AI](https%3A%2F%2Fforecast.safe.ai%2F)

FiveThirtyNine 自动化预测 AI，提供对各种查询的概率预测。针对未发生的事件预测准确率高达87%。运行逻辑是：

- 在网上查询涉及到预测内容的信息
- 基于事实摘要给出确定和不确定的理由
- 根据每个理由的强度和重要性进行评分
- 最后去掉极端负面和偏见给出最终概率

<image token="DC74b88cbo0pbgxGUn9cX7ronxb" width="2048" height="1152"/>

### [Lazy：AI 内容收集和笔记工具](https%3A%2F%2Flazy.so%2F)

用 Raycast 的方式收藏和整理内容，选中内容一键拉起之后直接保存，效率非常高，把摩擦降到最低。AI 介入了收集和查询的每个环节：

- 收藏的时候 AI 智能打标签
- 支持对收藏内容进行总结整理等多个操作
- 也可以对 AI 提问，会根据收藏的内容回答
- 收藏内容格式支持很全，可以在软件里预览
- 自动支持来源和人物筛选，比如某个人的推特

目前测试的话需要 30 美元三个月付费，没有免费试用，介意的话可以等等。

<image token="Om7Hb8agMouU6cx14sHcGUBPnBf" width="2048" height="1152"/>

## 精选文章 ✦

### [**a16z 专访李飞飞及World Labs联创**](https%3A%2F%2Fwww.youtube.com%2Fwatch%3Fv%3DvIXfYFB7aBI)

李飞飞和她的学生前几天刚刚创办了 World Labs，专注于构建构建大型世界模型。a16z对他们做了一次专访，介绍了他们为什么要研究空间智能以及与现在语言模型的区别。看完会对他们做的事情有更深的了解。

关于两者的这个区别这里很有意思：

语言是纯人工生成的信号，3D世界遵循物理定律,有其固有的结构和材料属性。

这么说来如果老马的XAI的目标是研究宇宙的话，更应该去发力空间智能了。

### [Open AI 研究员分享下阶段 LLM 训练核心](https%3A%2F%2Fx.com%2Fhwchung27%2Fstatus%2F1836842717302943774)

Open AI 研究员 **Hyung Won Chung**放出了他去年的一次分享。可能刚好讲到了可能关于 o1 的核心训练思路。

他的逻辑是 **不要“教授”，要激励**。

比如涉及 RL 时候常用来举例子的 AlphaGo。不要告诉模型如何才能赢得棋局，而应该引导模型学习什么是好的走法。

另一个非常好的比喻是：

"教人喜欢吃鱼并使其饥饿"：创造激励，让人自主学习包括钓鱼在内的多种获取食物的方法。

### [Open AI 举办了一个关于 Open AI o1 的 AMA](https%3A%2F%2Fx.com%2Fop7418%2Fstatus%2F1835153295855567356)

Open AI 举办了一个关于 Open AI o1 的 AMA。回答了非常多用户和开发者关注的o1 问题：

- 强调 o1 不是一个“系统”而是一个经过系统训练的模型。
- mini 在某些方面确实更好，只是世界知识不够多
- o1 模型即将支持更大的输入上下文
- o1 本身是有多模态能力的
- CoT token 不会被公开
- 提示可以影响模型思考问题方式
- 强化学习 (RL) 用于改善 o1 中的 CoT，GPT-4o 无法仅通过提示匹配其 CoT 性能
- 正在为模型添加广泛的世界知识

### [李继刚汉语新解及其他提示词](https%3A%2F%2Fmp.weixin.qq.com%2Fs%2F5YIpazVampk0y2j2konnKQ)

上周在中文 AI 圈子李继刚的汉语新解提示词甚至比 o1 发布还要热度高一些，这个提示词第一次让很多人知道原来提示词还能这么写，同时 Claude 原来这么强大。

汉语新解这个提示词直接输入到 Claude 中就可以直接生成一个排版精良的解释卡片，而且 Claude 输出文案也非常厉害。

这里面除了提示词外的核心要素就是两个一个是 Claude 3.5 的强大能力以及Artifact这个功能。

可惜的是国内没有一个模型用这个提示词能够复现 Claude 3.5 的结果，甚至 Artifact 这个功能都只有 Deepseek 做了。有时候真不知道这几家的产品团队和工程师每天上班是个什么状态。

[一泽自我介绍卡片提示词 ](https%3A%2F%2Fzkv549gmz8.feishu.cn%2Fwiki%2FYRf2wb6BAil2j9kXMiVcfGBSnhd)。

[任意领域 + 任意单词 = 方法论卡片 ](https%3A%2F%2Fmp.weixin.qq.com%2Fs%2FKa1ZjCJDOcqmV2vm9trnyQ)。

### [Runway：在生成媒体时代开拓新界面](https%3A%2F%2Frunwayml.com%2Fresearch%2Fpioneering-new-interfaces-age-generative-media)

Runway 探讨了一下他们关于未来生成式媒体工具界面和交互的设计原则。还展示了一些 Demo，对其他类似产品也可能会有很大的启发。未来的产品界面需要帮助生成多样化和动态化的内容。

主要遵循四个基本原则：

- 激发灵感与探索发现：能够促进"生成式白日梦"的系统,在这里,创作的过程与最终成果同样重要。
- 精准控制：将提供精细的调节能力,允许创作者在像素级别微调他们的作品。提供清晰的机制来与各种变体进行交互,深入可能性的潜在空间。
- 即时反馈：界面应该提供强大的、实时的反馈机制,将创作过程转变为真正的对话。你的每一个操作都能立即看到效果。

### [a16z：垂直 SaaS：现在植入了 AI](https%3A%2F%2Fa16z.com%2Fvertical-saas-now-with-ai-inside%2F)

主要探讨了垂直软件即服务（Vertical SaaS, VSaaS）如何
