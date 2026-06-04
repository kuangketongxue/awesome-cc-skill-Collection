---
name: experience-wechat-draft
description: 微信公众号草稿箱发布成功经验（2026-06-03）
metadata:
  type: reference
  originSessionId: 66819837-0474-4085-8442-3b44d93e48f4
---

# 微信公众号草稿箱发布成功经验

> 记录时间：2026-06-03
> 状态：✅ 已验证成功

---

## 📋 配置步骤

### 1. 环境准备

```bash
# 安装依赖
cd ~/.agents/skills/baoyu-post-to-wechat/scripts
bun install
```

### 2. 配置 API 凭证

创建 `~/.baoyu-skills/.env` 文件：

```env
WECHAT_APP_ID=你的AppID
WECHAT_APP_SECRET=你的AppSecret
```

### 3. 配置 EXTEND.md

文件位置：`~/.baoyu-skills/baoyu-post-to-wechat/EXTEND.md`

```yaml
default_theme: default
default_publish_method: api
default_author: 你的作者名
need_open_comment: 1
only_fans_can_comment: 0
```

### 4. IP 白名单配置

在微信公众平台后台添加你的 IP 到白名单：
- 登录 https://mp.weixin.qq.com
- 进入「开发」→「基本配置」
- 添加 IP：`124.240.107.22`

---

## 🔑 关键 API 流程

### 获取 Access Token

```javascript
const url = `https://api.weixin.qq.com/cgi-bin/token?grant_type=client_credential&appid=${appId}&secret=${appSecret}`;
```

### 上传封面图片

```javascript
const uploadUrl = `https://api.weixin.qq.com/cgi-bin/material/add_material?access_token=${accessToken}&type=image`;
```

**重要**：封面图片必须足够大（推荐 900x383 像素），否则会报错 "封面裁剪失败"

### 创建草稿

```javascript
const draftUrl = `https://api.weixin.qq.com/cgi-bin/draft/add?access_token=${accessToken}`;

const draftData = {
  articles: [{
    title: '文章标题',
    author: '作者',
    content: '<h1>标题</h1><p>内容</p>',
    thumb_media_id: thumbMediaId,  // 必须！
    digest: '摘要'
  }]
};
```

---

## ⚠️ 常见问题与解决方案

### 问题 1：invalid media_id (errcode: 40007)

**原因**：草稿箱 API 必须提供 `thumb_media_id` 参数

**解决**：先上传封面图片获取 media_id，再创建草稿

### 问题 2：封面裁剪失败 (errcode: 53402)

**原因**：封面图片太小（如 1x1 像素）

**解决**：使用推荐尺寸 900x383 像素的图片

```python
# 使用 Python 创建封面图片
from PIL import Image
img = Image.new('RGB', (900, 383), color=(33, 150, 243))
img.save('cover.png')
```

### 问题 3：Bun runtime 错误

**原因**：bun 未正确安装或不在 PATH 中

**解决**：
```bash
# 安装 bun
npm install -g bun

# 或检查 bun 路径
which bun
```

### 问题 4：API 连接失败

**原因**：IP 未添加到白名单

**解决**：在微信公众平台添加 IP 白名单

---

## 🚀 成功发布的完整代码

```bash
# 1. 获取 Access Token
TOKEN=$(curl -s "https://api.weixin.qq.com/cgi-bin/token?grant_type=client_credential&appid=YOUR_APP_ID&secret=YOUR_APP_SECRET" | jq -r '.access_token')

# 2. 上传封面图片
MEDIA_ID=$(curl -s -F "media=@cover.png" "https://api.weixin.qq.com/cgi-bin/material/add_material?access_token=$TOKEN&type=image" | jq -r '.media_id')

# 3. 创建草稿
curl -s -X POST "https://api.weixin.qq.com/cgi-bin/draft/add?access_token=$TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "articles": [{
      "title": "文章标题",
      "author": "作者",
      "content": "<h1>标题</h1><p>内容</p>",
      "thumb_media_id": "'$MEDIA_ID'",
      "digest": "摘要"
    }]
  }'
```

---

## 📝 经验总结

### 必须记住的要点

1. **thumb_media_id 是必须的** — 草稿箱 API 必须提供封面图片
2. **封面图片尺寸** — 推荐 900x383 像素，太小会报错
3. **IP 白名单** — 必须在微信公众平台配置
4. **Access Token 有效期** — 7200 秒（2小时）

### 可复用的模式

1. **API 认证流程**：获取 token → 上传素材 → 创建内容
2. **错误处理**：检查 errcode 和 errmsg
3. **图片上传**：使用 FormData 格式上传

### 下次使用时

直接使用 `baoyu-post-to-wechat` skill：

```bash
# 发布文章到草稿箱
cd ~/.agents/skills/baoyu-post-to-wechat/scripts
bun run wechat-api.ts article.md
```

---

**记录完成！** 此经验可用于后续微信公众号内容发布。
