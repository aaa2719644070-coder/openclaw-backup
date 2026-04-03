const puppeteer = require('puppeteer-core');
const edgePath = 'C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe';

(async () => {
  const browser = await puppeteer.launch({
    executablePath: edgePath,
    headless: 'new',
    args: ['--no-sandbox', '--disable-setuid-sandbox']
  });
  
  const page = await browser.newPage();
  await page.setUserAgent('Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36');
  
  const videoId = '7621857281471683442';
  const url = 'https://www.douyin.com/video/' + videoId;
  
  console.log('Fetching:', url);
  
  try {
    await page.goto(url, { waitUntil: 'networkidle2', timeout: 30000 });
    await new Promise(r => setTimeout(r, 5000));
    
    const title = await page.title();
    console.log('Page Title:', title);
    
    // 截图保存
    await page.screenshot({ path: 'douyin-screenshot.png', fullPage: false });
    console.log('Screenshot saved');
    
    // 获取页面内容
    const content = await page.evaluate(() => {
      const getText = (selector) => {
        const el = document.querySelector(selector);
        return el ? el.textContent.trim() : '';
      };
      
      // 获取所有可能的文本内容
      const bodyText = document.body.innerText;
      const desc = getText('[data-e2e="video-desc"]') || 
                   getText('.video-info-detail') ||
                   getText('h1') ||
                   getText('[class*="desc"]');
      const author = getText('[data-e2e="video-author-nickname"]') ||
                     getText('[class*="author"]');
      
      return { desc, author, bodyText: bodyText.substring(0, 5000) };
    });
    
    console.log('Description:', content.desc);
    console.log('Author:', content.author);
    console.log('Body text preview:', content.bodyText.substring(0, 2000));
    
  } catch (err) {
    console.error('Error:', err.message);
  }
  
  await browser.close();
})();
