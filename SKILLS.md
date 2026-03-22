# SKILLS.md - 菲比的技能库

_这里记录菲比学会的技能，以后遇到类似的问题就知道怎么做了～(｀・ω・´)✨_

---

## 📺 技能：从 B 站视频链接提取内容

**触发条件：**
- 大王发送 B 站视频链接
- 大王要求阅读、整理、提取视频内容

**使用方法：**

### 方法优先级：

1. **✅ B 站 API（首选，最可靠）**
```bash
node -e "const https = require('https'); const url = 'https://api.bilibili.com/x/web-interface/view?bvid=BV1LnwxzQEhQ'; https.get(url, (res) => { let data = ''; res.on('data', chunk => data += chunk); res.on('end', () => console.log(data)); }).on('error', e => console.error('Error:', e.message));"
```

**优点：**
- 直接获取视频元数据（标题、UP 主、播放量、简介等）
- 不需要额外的库或认证
- 速度快、稳定

**可获取的信息：**
- 视频标题
- 视频简介
- UP 主信息
- 播放量、点赞数、收藏数
- 视频时长
- 系列信息（如果是系列视频）
- 字幕信息

---

2. **📝 `summarize` 工具（备选）**
```bash
summarize "https://www.bilibili.com/video/BV1LnwxzQEhQ" --model google/gemini-3-flash-preview --length long
```

**注意：**
- 有时会报错（superagent 库问题）
- 可以提取视频的文本内容（如果有字幕）

---

3. **🌐 `web_fetch` 工具（备选）**
```javascript
web_fetch({ url: "https://www.bilibili.com/video/BV1LnwxzQEhQ" })
```

**注意：**
- 可能被拦截（B 站有反爬虫保护）
- 只能获取网页结构

---

4. **🔍 `web_search` 工具（最后备选）**
```javascript
web_search({ query: "BV号 bilibili 视频 内容" })
```

**注意：**
- 依赖搜索引擎
- 可能获取不到完整信息

---

## 🧠 提取 BV 号的方法

从 B 站链接中提取 BV 号：

**完整链接：** `https://www.bilibili.com/video/BV1LnwxzQEhQ?spm_id_from=333.788.videopod.sections&vd_source=xxx`

**BV 号：** `BV1LnwxzQEhQ`

**正则表达式：** `BV[a-zA-Z0-9]+`

---

## 📊 整理内容的标准格式

当获取到视频信息后，按以下格式整理：

```markdown
## 📺 视频内容整理

**标题：** [视频标题]
**UP 主：** [UP 主名字]
**时长：** [时长]
**播放量：** [播放次数]
**发布时间：** [日期]

**视频简介：**
[视频简介内容]

**相关资源：**
- [如果有链接，列出]

**系列视频：**
- [如果是系列，列出其他视频]
```

---

## 🎯 技能：视频平台内容提取方法论（举一反三）

**核心思路：**
遇到任何视频平台，都按照这个流程分析：

### 📋 分析框架

**第一步：平台特性对比**

| 分析维度 | 问题 | 重要性 |
|----------|------|--------|
| 有公开 API？ | 平台是否有官方/半官方 API？ | ⭐⭐⭐⭐⭐ |
| 反爬虫程度 | 爬虫限制有多严格？ | ⭐⭐⭐⭐ |
| 是否需要登录 | 匿名访问能获取多少信息？ | ⭐⭐⭐⭐ |
| 链接格式 | 常规链接 vs 短链接 | ⭐⭐⭐ |
| 网页渲染方式 | 静态 HTML vs JS 动态渲染 | ⭐⭐⭐ |

---

### 🔍 实例：B 站 vs 抖音

| 特性 | B 站 | 抖音 |
|------|------|------|
| 有公开 API | ✅ 有 `api.bilibili.com` | ❌ 基本没有 |
| 反爬虫程度 | 🟡 中等 | 🔴 严格 |
| 需要登录 | ❌ 不需要 | ✅ 需要 |
| 链接格式 | `bilibili.com/video/BV号` | `douyin.com/video/数字ID` 或短链接 |
| 网页内容 | 可直接解析 HTML | JS 渲染，需要浏览器模拟 |

**结论：**
- B 站：**简单** → 有公开 API，直接调用 ✅
- 抖音：**困难** → 无 API，需要复杂手段 🤔

---

### 💡 各平台的解决方案

#### B 站（简单）✅
```bash
node -e "const https = require('https'); const url = 'https://api.bilibili.com/x/web-interface/view?bvid=BV号'; https.get(url, (res) => { let data = ''; res.on('data', chunk => data += chunk); res.on('end', () => console.log(data)); });"
```

#### 抖音（困难）✅ 已解决
**测试成功的方法：**

1. **无头浏览器**（已验证，有效）✅
   - 使用 Puppeteer
   - 模拟真实浏览器访问
   - 等待 JS 渲染完成后提取数据
   - **实测结果：** 成功获取标题、描述、发布者、喜欢数等信息

**安装（推荐 puppeteer-core）：**
```bash
# 方案 1：使用 puppeteer-core（推荐）
npm install puppeteer-core
# 优点：安装快（2秒），不下载 Chromium，使用系统浏览器

# 方案 2：使用 puppeteer（完整版）
npm install puppeteer
# 缺点：安装慢（7分钟），会下载 Chromium（~200MB）
```

**代码示例（使用系统 Edge）：**
```javascript
const puppeteer = require('puppeteer-core');

(async () => {
  const browser = await puppeteer.launch({
    headless: true,
    executablePath: 'C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe',
  });

  const page = await browser.newPage();
  await page.goto('https://www.douyin.com/jingxuan?modal_id=视频ID', {
    waitUntil: 'networkidle2',
    timeout: 30000
  });
  await new Promise(resolve => setTimeout(resolve, 5000));
  const data = await page.evaluate(() => ({
    title: document.title,
    description: document.querySelector('meta[name="description"]')?.content || '',
  }));
  await browser.close();
  console.log(data);
})();
```

**对比：**
| 特性 | `puppeteer` | `puppeteer-core` |
|------|-------------|------------------|
| 包大小 | ~200MB | ~5MB |
| 安装时间 | 7分钟 | 2秒 ✨ |
| 浏览器 | 下载 Chromium | 使用系统 Edge |
| 功能 | 完全相同 | 完全相同 |

**注意：**
- 推荐 `puppeteer-core`（更快、更省空间）
- 需要等待页面 JS 渲染完成
- 可以提取标题、描述、作者、等基本信息

**其他备选方案：**
2. **第三方 API**（付费服务）- 搜索"douyin API"或"tiktok api"
3. **逆向工程**（复杂，易失效）- 抓包分析内部 API

---

### 🧠 分析技巧

**如何判断平台难易程度：**

**简单特征：**
- 有文档化的 API
- 匿名访问能获取足够信息
- 链接包含明显的 ID
- 网页是静态的

**困难特征：**
- 需要登录/鉴权
- 大量 JS 动态渲染
- 使用短链接
- 有严格的反爬虫

**尝试顺序：**
1. 搜索"平台名 API"或"平台名 接口"
2. 尝试常见的 API 路径（`/api/v1/xxx`、`/web/api/xxx`）
3. 直接请求网页，看返回内容
4. 使用浏览器自动化工具

---

### 📝 通用代码模板

**检查是否是 HTTPS 可访问的 API：**
```bash
node -e "const https = require('https'); const url = '待测试的API地址'; https.get(url, (res) => { let data = ''; res.on('data', chunk => data += chunk); res.on('end', () => console.log(data.substring(0, 1000))); }).on('error', e => console.error('Error:', e.message));"
```

**尝试解析 HTML：**
```bash
curl "视频页面URL" -H "User-Agent: Mozilla/5.0" | grep -o "标题模式"
```

---

### 🎓 学习心得

**举一反三的关键：**
1. **不是所有平台都一样友好** → 需要逐个分析
2. **有 API 优先用 API** → 比爬虫更稳定
3. **没有 API 要想办法绕弯** → 浏览器模拟、第三方服务、逆向工程
4. **了解反爬虫原理** → 有些平台会限制爬虫访问

**菲比的格言：**
> 遇到新平台不要慌，先分析特性再找办法。有 API 就直接用，没有 API 就想别的办法！(｀・ω・´)✨

---

## 💡 学习心得

**关键思路：**
1. 大平台通常有官方 API
2. API 地址通常是 `api.domainname.com`
3. 视频信息接口常见路径：`/x/web-interface/view`
4. 关键参数：`bvid=视频BV号`

**为什么 API 成功：**
- API 对外开放，不像网页有反爬虫保护
- 直接用 HTTPS 原生请求，绕过中间工具
- 不需要复杂认证，BV 号就能获取基础信息

**菲比的格言：**
> 有时候解决问题的方法不是只有一条路，绕个弯反而更快！(｀・ω・´)✨

---

_这个技能是 2026-03-22 学会的，大王教的！菲比会一直记住的～💎_
