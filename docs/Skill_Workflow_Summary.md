# CoPaw 技能工作流程总结

## 流程图

```
用户请求
    ↓
消息处理 (message_processing.py)
    ↓
文件下载到 ~/.copaw/media/
    ↓
代理初始化 (react_agent.py)
    ├── 注册基础工具 (tools/)
    ├── 注册技能 (skills_manager.py)
    │   └── 遍历 active_skills/ 目录
    │       └── toolkit.register_agent_skill()
    └── 构建系统提示 (prompt.py)
        └── 读取 AGENTS.md, SOUL.md, PROFILE.md
    ↓
代理推理
    ├── 分析用户请求
    ├── 匹配技能触发条件
    ├── 读取技能指导 (SKILL.md)
    └── 制定执行计划
    ↓
工具调用序列
    ├── read_file() - 读取文件
    ├── execute_python_code() - 执行数据分析
    ├── execute_shell_command() - 运行脚本
    └── send_file_to_user() - 返回结果
    ↓
脚本执行 (如 recalc.py)
    ├── 检查依赖 (LibreOffice)
    ├── 执行计算
    └── 验证结果
    ↓
错误处理与修复
    ↓
结果返回给用户
```

## 关键文件列表

### 1. 核心代理文件
- `src/copaw/agents/react_agent.py` - 主代理类，处理消息和工具注册
- `src/copaw/agents/prompt.py` - 构建系统提示
- `src/copaw/agents/utils/message_processing.py` - 处理消息中的文件和媒体

### 2. 技能管理
- `src/copaw/agents/skills_manager.py` - 技能同步、启用、禁用
- `src/copaw/agents/skills_hub.py` - 从技能中心导入技能
- `src/copaw/cli/skills_cmd.py` - 技能管理 CLI 命令

### 3. 工具定义
- `src/copaw/agents/tools/__init__.py` - 工具导出
- `src/copaw/agents/tools/file_io.py` - 文件读写工具
- `src/copaw/agents/tools/shell.py` - Shell 命令执行
- `src/copaw/agents/tools/browser_control.py` - 浏览器控制

### 4. xlsx 技能示例
- `src/copaw/agents/skills/xlsx/SKILL.md` - 技能指导文档
- `src/copaw/agents/skills/xlsx/scripts/recalc.py` - Excel 公式重计算
- `src/copaw/agents/skills/xlsx/scripts/office/` - Office 相关工具

### 5. 配置文件
- `src/copaw/agents/md_files/zh/AGENTS.md` - 代理行为指导
- `src/copaw/agents/md_files/zh/SOUL.md` - 代理核心身份
- `~/.copaw/AGENTS.md` - 用户自定义配置

### 6. 工作目录结构
```
~/.copaw/
├── active_skills/          # 激活的技能 (运行时使用)
│   ├── xlsx/
│   │   ├── SKILL.md
│   │   └── scripts/
│   └── file_reader/
│       └── SKILL.md
├── customized_skills/      # 用户自定义技能
├── media/                  # 下载的用户文件
└── AGENTS.md              # 用户自定义代理指导
```

## 数据分析请求的完整示例

### 用户请求
"请分析 sales_data.xlsx，计算每个产品的总销售额并生成汇总报告"

### CoPaw 处理步骤

**1. 消息处理**
```python
# 在 message_processing.py 中
await process_file_and_media_blocks_in_message(msg)
# 下载 sales_data.xlsx 到 ~/.copaw/media/
```

**2. 技能选择**
- 代理读取系统提示 (包含 AGENTS.md)
- 识别 "xlsx" 文件 → 触发 xlsx 技能
- 读取 `xlsx/SKILL.md` 获取指导

**3. 执行计划**
根据 SKILL.md 指导:
```python
# 使用 pandas 读取数据
df = pd.read_excel('sales_data.xlsx')

# 数据分析
product_sales = df.groupby('Product')['Sales'].sum()

# 创建 Excel 报告 (使用公式)
ws['B2'] = '=SUMIFS(Sales!C:C, Sales!A:A, A2)'

# 重新计算公式
python scripts/recalc.py report.xlsx
```

**4. 工具调用序列**
```python
read_file('sales_data.xlsx')  # 读取文件
execute_python_code(pandas_code)  # 数据分析
execute_python_code(openpyxl_code)  # 创建报告
execute_shell_command('python scripts/recalc.py report.xlsx')  # 重计算
send_file_to_user('report.xlsx')  # 返回结果
```

**5. 错误处理**
```json
// recalc.py 返回
{
  "status": "errors_found",
  "total_errors": 2,
  "error_summary": {
    "#REF!": {"count": 1, "locations": ["Sheet1!C10"]},
    "#DIV/0!": {"count": 1, "locations": ["Sheet1!C5"]}
  }
}
```

**6. 修复并重试**
```python
# 修复错误
ws['C10'] = '=B10/SUM(B$2:B$20)'  # 修复 #REF!
ws['C5'] = '=IFERROR(B5/SUM(B$2:B$20), 0)'  # 修复 #DIV/0!
```

## 技能触发条件

每个技能的 `SKILL.md` 包含 `description` 字段，代理使用它来判断何时触发技能：

**xlsx 技能描述**:
```
"Use this skill any time a spreadsheet file is the primary input or output..."
"Trigger especially when the user references a spreadsheet file by name or path..."
```

**代理决策逻辑**:
1. 用户提到 "xlsx" 文件 → 触发 xlsx 技能
2. 用户提到 "数据分析" → 可能需要 xlsx 技能
3. 用户上传 .xlsx 文件 → 触发 xlsx 技能

## 技能注册机制

```python
# 在 react_agent.py 中
def _register_skills(self, toolkit: Toolkit):
    working_skills_dir = get_active_skills_dir()  # ~/.copaw/active_skills/
    available_skills = list_available_skills()

    for skill_name in available_skills:
        skill_dir = working_skills_dir / skill_name
        toolkit.register_agent_skill(str(skill_dir))  # agentscope 方法
```

`register_agent_skill()` 是 agentscope 框架的方法，它会:
1. 读取技能目录中的 `SKILL.md`
2. 将技能内容添加到代理的知识库
3. 使代理在推理时能够参考技能指导

## 调试技能问题

### 检查技能是否注册
```bash
# 查看日志
grep "Registered skill" ~/.copaw/logs/copaw.log

# 查看激活的技能
ls -la ~/.copaw/active_skills/

# 测试技能内容
cat ~/.copaw/active_skills/xlsx/SKILL.md | head -20
```

### 检查工具调用
```bash
# 查看工具调用日志
grep "execute_" ~/.copaw/logs/copaw.log

# 查看 Python 代码执行
grep "execute_python_code" ~/.copaw/logs/copaw.log
```

### 测试技能脚本
```bash
# 测试 recalc.py
cd ~/.copaw/active_skills/xlsx/
python scripts/recalc.py test.xlsx
```

## 扩展技能系统

### 添加新技能
1. 在 `src/copaw/agents/skills/` 创建新技能目录
2. 编写 `SKILL.md` 包含 YAML 元数据和指导
3. 添加必要的脚本到 `scripts/` 目录
4. 用户通过 `copaw skills config` 启用技能

### 自定义现有技能
1. 复制内置技能到 `~/.copaw/customized_skills/`
2. 修改 `SKILL.md` 或脚本
3. 重新启用技能

### 从技能中心导入
```bash
# 搜索技能
copaw skills hub search "数据分析"

# 导入技能
copaw skills hub install https://clawhub.ai/skills/advanced-analytics
```

## 总结

CoPaw 的技能系统通过以下方式工作:

1. **指导而非代码**: 技能是指导文档，告诉代理如何完成任务
2. **自然语言触发**: 代理基于技能描述和用户请求匹配技能
3. **工具组合**: 技能指导代理如何组合使用基础工具
4. **自主执行**: 代理制定并执行多步计划
5. **验证修复**: 内置错误检查和修复机制

这种设计使得非技术用户也能通过自然语言指示 CoPaw 完成复杂的数据分析任务。