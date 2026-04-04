# Agent Browser React 兼容操作指南

## 问题背景

React 的受控组件（controlled components）不能用普通的 `element.value = xxx` 设置值，因为：
1. React 用虚拟 DOM 管理状态
2. 直接修改 value 不会触发 React 的 onChange 事件
3. 需要用 React 原生的 setter 才能正确更新

## 核心方法

### 1. 设置 input/textarea 值

```javascript
// 错误方法 ❌
element.value = '新值';

// 正确方法 ✅
const nativeInputValueSetter = Object.getOwnPropertyDescriptor(
  window.HTMLTextAreaElement.prototype, 'value'
).set;
nativeInputValueSetter.call(element, '新值');
element.dispatchEvent(new Event('input', { bubbles: true }));
```

### 2. 触发 Enter 发送

```javascript
// 需要触发完整的键盘事件序列
const input = document.querySelector('textarea');
input.dispatchEvent(new KeyboardEvent('keydown', { 
  key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true 
}));
input.dispatchEvent(new KeyboardEvent('keypress', { 
  key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true 
}));
input.dispatchEvent(new KeyboardEvent('keyup', { 
  key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true 
}));
```

## Agent Browser 完整流程

```bash
# 1. 打开页面
agent-browser open "http://127.0.0.1:18789/chat?session=agent:researcher:main&token=YOUR_TOKEN"

# 2. 设置消息值（用 eval 执行 JS）
agent-browser eval "
const ta = document.querySelector('textarea');
const nativeInputValueSetter = Object.getOwnPropertyDescriptor(window.HTMLTextAreaElement.prototype, 'value').set;
nativeInputValueSetter.call(ta, '你的消息内容');
ta.dispatchEvent(new Event('input', { bubbles: true }));
'Set'
"

# 3. 触发 Enter 发送
agent-browser eval "
const input = document.querySelector('textarea');
input.dispatchEvent(new KeyboardEvent('keydown', { key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true }));
input.dispatchEvent(new KeyboardEvent('keypress', { key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true }));
input.dispatchEvent(new KeyboardEvent('keyup', { key: 'Enter', code: 'Enter', keyCode: 13, which: 13, bubbles: true }));
'Sent'
"

# 4. 等待回复
agent-browser wait 30

# 5. 获取结果
agent-browser snapshot
```

## 封装脚本

使用封装好的脚本：

```powershell
# 发送消息给弗弗
.\scripts\agent-browser-react-send.ps1 -Message "搜索免费天气API" -Session "agent:researcher:main"

# 发送消息给小卡
.\scripts\agent-browser-react-send.ps1 -Message "写一个Python脚本" -Session "agent:coder:main"
```

## 注意事项

1. **变量名不要重复** - 在同一个页面多次 eval 时，用不同的变量名（如 `ta`, `input`, `element`）避免 `Identifier already declared` 错误

2. **等待时间足够** - AI 回复需要时间，wait 至少 20-30 秒

3. **检查发送状态** - 发送成功后输入框会变空，出现 "Stop generating" 按钮表示正在生成

4. **特殊字符转义** - 消息中的反引号、美元符号等需要转义

## 其他 React 表单操作

### 点击按钮

```bash
# 如果按钮有 aria-label
agent-browser click "button[aria-label='Send message']"

# 或用 find role
agent-browser find role button click --name "Send"
```

### 选择下拉框

```javascript
// React select 也需要原生 setter
const select = document.querySelector('select');
const nativeSelectValueSetter = Object.getOwnPropertyDescriptor(
  window.HTMLSelectElement.prototype, 'value'
).set;
nativeSelectValueSetter.call(select, 'option-value');
select.dispatchEvent(new Event('change', { bubbles: true }));
```

### 复选框

```javascript
// React checkbox
const checkbox = document.querySelector('input[type="checkbox"]');
const nativeCheckboxSetter = Object.getOwnPropertyDescriptor(
  window.HTMLInputElement.prototype, 'checked'
).set;
nativeCheckboxSetter.call(checkbox, true);
checkbox.dispatchEvent(new Event('change', { bubbles: true }));
```

---

_最后更新: 2026-04-04_
