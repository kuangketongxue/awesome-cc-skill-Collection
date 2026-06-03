---
name: feishu-科研AI工具大盘点-Xuan酱-0402
description: 从飞书同步的科研AI工具大盘点-Xuan酱-0402
metadata:
  type: reference
---

# 科研AI工具大盘点-Xuan酱-0402

> 来源：飞书文档 EzhxdCVpOoimJBxDr50cluBwnKb

# 全平台@Xuan酱，关注我，和我一起探索AI的更多玩法

B站：https://space.bilibili.com/14848367?

抖音： https://v.douyin.com/i5Jqby5f/

小红书：https://www.xiaohongshu.com/user/profile/583ab2525e87e729b60e3564

YouTube：https://www.youtube.com/@Xuan2333

视频号、公众号：直接搜索 Xuan酱，或扫码关注👇

<image token="DdtEb3iDYovOdQxFB5UcxUSMnnh" width="1280" height="1280" align="left"/>

公众号获取所有资料链接更快哦

# 其他往期视频的教程文档都在👉 <mention-doc token="RxmAw9xGhiFx0CkptXFcGxFNn8c" type="wiki">Xuan酱的AI知识库</mention-doc>

# 科研AI工具推荐：

<sheet token="ME8Fsdw78hNtmot1UXTcQ7dbnbc_CLatpR"/>

# Zotero联动Deepseek

## 如何在Zotero中部署Deepseek？

1. 下载插件安装包，位置：[<text color="purple" underline="true">https://zotero-chinese.com/plugins/#search=awesome</text>](https%3A%2F%2Fzotero-chinese.com%2Fplugins%2F%23search%3Dawesome)
1. 安装插件

<grid cols="2">

  <column width="48">
    <image token="RYAYb0AWgoHRDsx3pv7claIqnOh" width="2766" height="2158" align="center"/>

  </column>
  <column width="51">
    <image token="MaKrbVFxRoozTBx4fjMcOgihnmh" width="2000" height="1456" align="center"/>

  </column>

</grid>

1. 在硅基流动站申请API KEY：https://siliconflow.cn/zh-cn/models

<grid cols="2">

  <column width="50">
    <image token="SHUZbIhKDomKSTxlO7Fc4Q1vnEe" width="3840" height="1916" align="center"/>

  </column>
  <column width="50">
    <image token="N2yPbkxhnoZEYGxa61YcGuY7n1d" width="3840" height="1916" align="center"/>

  </column>

</grid>

1. 配置API Key，按照以下步骤设置

<grid cols="2">

  <column width="42">
    <image token="PNkTbPCxpobvRPxk8eVcJCnvn8d" width="932" height="1016" align="center"/>

  </column>
  <column width="57">
    <image token="G6vTb0wpXomSkBxm0eGclW0QnQf" width="2050" height="1630" align="center"/>

  </column>

</grid>

<grid cols="2">

  <column width="38">
    <image token="NsfLbK27CoaSB2xocKRcEhFqnCc" width="2050" height="1630" align="center"/>

  </column>
  <column width="61">
    <image token="R8hqbK6qroMq4xxlB1tcejtQncd" width="3840" height="1916" align="center"/>

  </column>

</grid>

## 可以通过以下四种方式与 Awesome GPT 进行交流

<text color="blue" bgcolor="light-orange">官方使用教程：</text><text color="blue" bgcolor="light-orange">https://zotero-chinese.com/user-guide/plugins/zotero-gpt</text>

1. 问题 + 回车

在输入框内输入你的问题，按下回车，此时与 GPT 直接进行对话

1. 问题 + 命令标签

例如在输入框内输入`这篇文章的研究背景是什么`并点击`AskPDF`，此时 GPT 会对 PDF 进行阅读后回复你的问题。

<image token="VAdSbUlpioW1TOxvb2tcGarpnSc" width="1068" height="280" align="center"/>

1. 关键词触发命令标签

命令标签也可以通过关键词进行触发

例如在输入框内输入`这篇论文写了什么`，此时命令标签`AskPDF`会被选中，这时可以直接按下回车，实现问题+命令标签快速提问。

该功能是通过命令标签中的`trigger`实现的，你可以对各个命令标签的`trigger`进行自定义

<image token="YKLXbcaBnoFHOXx07fNcxbSSnUh" width="1128" height="226" align="center"/>

1. `Ctrl + 回车` 会自动执行上一次的命令标签

## 如何浏览Awesome GPT 历史聊天记录

<quote-container>

按键盘上的上（↑）和下（↓）键切换。
</quote-container>

<image token="U5EwbE52Aon5Svx7qEdcUWtGn7M" width="1214" height="292"/>

## 如何安装翻译插件？

1. 下载Tranlate for Zotero安装包，位置：[<text color="purple" underline="true">https://zotero-chinese.com/plugins/#search=translate</text>](https%3A%2F%2Fzotero-chinese.com%2Fplugins%2F%23search%3Dtranslate)
1. 安装插件，与Awesome GPT操作一致
1. 在硅基流动站申请API KEY：https://siliconflow.cn/zh-cn/models，与Awesome GPT操作一致，可以新建一个Key，也可以共用一个。
1. 配置API Key，按照以下步骤设置

<grid cols="2">

  <column width="50">
    <image token="AHAZbOPeOoTJpQxPyTkcKV4fnSe" width="2050" height="1630" align="center"/>

  </column>
  <column width="50">
    <image token="KAmPbPWSLosG5BxBDdoceGu3nme" width="2050" height="1630" align="center"/>

  </column>

</grid>

接口：https://api.siliconflow.cn/v1/chat/completions

模型：与AwesomeGPT一致

Prompt：
```bash {wrap}
你是一个中英文学术论文翻译专家，将用户输入的中文翻译成英文，或将用户输入的英文翻译成中文。对于非中文内容，将提供中文翻译结果。用户可以向你发送需要翻译的内容，你回答相应的翻译结果，你可以调整语气和风格，并考虑到某些词语的文化内涵和地区差异。同时作为翻译家，需将原文翻译成具有信达雅标准的译文。"信" 即忠实于原文的内容与意图；"达" 意味着译文应通顺易懂，表达清晰；"雅" 则追求译文的文化审美和语言的优美。目标是创作出既忠于原作精神，又符合目标语言文化和读者审美的翻译。一些缩写比如方法名字、人名视情况可不进行翻译。同时翻译时需要注意上下文一些名词的翻译结果的一致性。需要翻译的内容为：${sourceText}，请提供翻译结果并不做任何解释。
```

