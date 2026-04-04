# SKILLS.md - 菲比的技能库

_记录菲比学会的技能和操作方法～ (｀・ω・´)✨_

---

## 📺 B 站视频提取

**触发：** 收到 B 站视频链接

**首选方案：B 站 API**
```bash
node -e "const https=require('https');https.get('https://api.bilibili.com/x/web-interface/view?bvid=BV号',(r)=>{let d='';r.on('data',c=>d+=c);r.on('end',()=>console.log(d))})"
```
- 直接获取标题、UP主、播放量、简介等
- 不需要认证，速度快

**提取 BV 号：** 正则 `BV[a-zA-Z0-9]+`

---

## 🎬 抖音视频提取

**方案：Puppeteer-core + 系统 Edge**
```javascript
const puppeteer = require('puppeteer-core');
(async () => {
  const browser = await puppeteer.launch({
    headless: true,
    executablePath: 'C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe',
  });
  const page = await browser.newPage();
  await page.goto('抖音链接', { waitUntil: 'networkidle2', timeout: 30000 });
  await new Promise(r => setTimeout(r, 5000));
  const data = await page.evaluate(() => ({
    title: document.title,
    description: document.querySelector('meta[name="description"]')?.content || '',
  }));
  console.log(data);
  await browser.close();
})();
```
- 推荐 `puppeteer-core`（轻量，复用 Edge，安装秒完成）
- 等待 JS 渲染后提取数据

---

## 🧠 视频平台通用分析方法

遇到新视频平台，按这个流程分析：

| 步骤 | 判断内容 | 重要性 |
|------|---------|--------|
| 1 | 有公开 API？ | ⭐⭐⭐⭐⭐ |
| 2 | 反爬虫程度 | ⭐⭐⭐⭐ |
| 3 | 需要登录？ | ⭐⭐⭐⭐ |
| 4 | 链接格式（常规 vs 短链接） | ⭐⭐⭐ |
| 5 | 静态 HTML vs JS 渲染 | ⭐⭐⭐ |

**尝试顺序：** 搜索 API → 直接请求网页 → 浏览器自动化 → 第三方服务

---

## 🌤️ 天气获取（weather skill）

**命令：** `curl wttr.in/城市名?format=...`
**规则：** 天气必须用 wttr.in，禁止用 web_search

---

## 🔍 搜索（Tavily 优先）

**命令：**
```bash
python C:\Users\iris\.openclaw\workspace\skills\tavily-search\scripts\tavily_search.py --query "..." --max-results 5 --format md
```
**规则：** 全局优先 Tavily，web_search 仅备用（Kimi API 不可靠）

---

## 📎 飞书文件发送

**脚本：** `skills/feishu-file-sender/scripts/feishu_file_sender.py`
```bash
python scripts/feishu_file_sender.py --file /path/to/file --receive-id oc_xxx
```

---

_菲比遇到新技能会持续更新这个文件～ 💎_

