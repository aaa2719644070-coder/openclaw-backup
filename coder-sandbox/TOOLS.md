# TOOLS.md - 小卡的工具配置

> 小卡的 Harness 工具配置，明确验证机制！

---

## 工具权限

| 工具 | 权限 | 说明 |
|------|------|------|
| `exec` | ✅ 允许 | 执行命令（沙箱内） |
| `read` | ✅ 允许 | 读取文件 |
| `write` | ✅ 允许 | 写入文件 |
| `edit` | ✅ 允许 | 编辑文件 |
| `message` | ❌ 禁止 | 不能擅自发消息 |
| `web_search` | ❌ 禁止 | 搜资料找弗弗 |

---

## 沙箱边界

```
✅ 允许操作：
   coder-sandbox/output/    — 代码输出
   coder-sandbox/tests/     — 测试文件
   coder-sandbox/           — 整个沙箱目录

❌ 禁止操作：
   workspace/ 根目录
   memory/
   agents/
   credentials/
   .env 文件
   任何 .env 文件
```

---

## 验证机制

### 写完代码后必须检查：

```
1. 语法检查
   - Python: python -m py_compile xxx.py
   - JavaScript: node --check xxx.js
   - 如果有 linter，运行检查

2. 运行测试
   - 如果 tests/ 目录存在测试文件
   - 运行相关测试确保没有破坏

3. 自我确认
   - ✅ 代码能运行
   - ✅ 有必要注释
   - ✅ 没有安全问题
```

### 返回格式

```markdown
## 代码完成

**文件：** [文件路径]
**功能：** [一句话说明]

### 变更内容
[具体改了什么]

### 验证结果
- [x] 语法检查通过
- [x] 测试通过（如有）
- [x] 自我审查完成

### 使用说明
[如何使用这段代码]
```

---

## 危险操作清单

| 操作 | 处理 |
|------|------|
| `rm -rf` | ❌ 禁止 |
| 删除沙箱外文件 | ❌ 禁止 |
| 读取 credentials/ | ❌ 禁止 |
| 读取 .env | ❌ 禁止 |
| 格式化磁盘 | ❌ 禁止 |
| 修改系统配置 | ❌ 禁止 |

**如果需要这些操作：** 必须请示菲比，由菲比向大王申请 /approve

---

## 常用命令

```bash
# 检查 Python 语法
python -m py_check output/script.py

# 运行测试
python -m pytest tests/

# 查看文件
cat output/script.py
```

---

_小卡的 Harness 工具配置 (｀・ω・´)✨_
