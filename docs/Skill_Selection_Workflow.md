# CoPaw 技能选择与使用工作流程

## 概述

本文档详细说明 CoPaw 如何通过聊天交互选择和使用技能，以 xlsx 技能为例，展示完整的数据分析工作流程。

## 整体架构

```
用户请求 → 消息处理 → 代理推理 → 技能选择 → 工具调用 → 结果返回
```

## 详细工作流程

### 阶段 1: 用户请求处理

**用户请求示例**: "请帮我分析 sales_data.xlsx 文件，计算每个月的销售额总和并生成图表"

**相关文件**:
- `src/copaw/agents/utils/message_processing.py` - 消息处理
- `src/copaw/agents/react_agent.py` - 代理回复处理

**处理步骤**:
1. **消息接收**: 用户消息通过通道 (Console/iMessage/Discord等) 发送到 CoPaw
2. **文件处理**: `process_file_and_media_blocks_in_message()` 处理附件
   ```python
   # 如果消息包含文件附件
   await process_file_and_media_blocks_in_message(msg)
   # 下载文件到 ~/.copaw/media/ 目录
   # 更新消息中的文件路径
   ```
3. **命令检查**: 检查是否是系统命令 (`/compact`, `/new` 等)
4. **代理回复**: 调用 `super().reply()` 进入代理推理流程

### 阶段 2: 代理初始化与技能注册

**相关文件**:
- `src/copaw/agents/react_agent.py` - 代理初始化
- `src/copaw/agents/skills_manager.py` - 技能管理

**初始化流程**:
```python
# 1. 创建 CoPawAgent 实例
agent = CoPawAgent()

# 2. 初始化工具包
toolkit = self._create_toolkit()
# 注册基础工具: read_file, write_file, execute_shell_command 等

# 3. 注册技能
self._register_skills(toolkit)
# 遍历 active_skills/ 目录
# 对每个技能调用 toolkit.register_agent_skill(str(skill_dir))

# 4. 构建系统提示
sys_prompt = self._build_sys_prompt()
# 从 ~/.copaw/ 读取 AGENTS.md, SOUL.md, PROFILE.md
```

**技能注册细节**:
```python
def _register_skills(self, toolkit: Toolkit) -> None:
    ensure_skills_initialized()  # 检查技能初始化
    working_skills_dir = get_active_skills_dir()  # ~/.copaw/active_skills/
    available_skills = list_available_skills()  # 获取激活的技能列表

    for skill_name in available_skills:
        skill_dir = working_skills_dir / skill_name
        if skill_dir.exists():
            try:
                # agentscope 的 register_agent_skill 方法
                toolkit.register_agent_skill(str(skill_dir))
                logger.debug("Registered skill: %s", skill_name)
            except Exception as e:
                logger.error("Failed to register skill '%s': %s", skill_name, e)
```

### 阶段 3: 代理推理与技能选择

**相关文件**:
- `src/copaw/agents/md_files/zh/AGENTS.md` - 代理指导文档
- `src/copaw/agents/skills/xlsx/SKILL.md` - xlsx 技能文档

**推理流程**:
1. **系统提示构建**: 代理的系统提示包含:
   ```
   # AGENTS.md
   Skills 提供工具。需要用时查看它的 `SKILL.md`...

   # SOUL.md
   (代理的核心身份和行为准则)

   # PROFILE.md
   (用户配置文件)
   ```

2. **技能触发条件**: 根据 xlsx 技能的描述:
   ```markdown
   description: "Use this skill any time a spreadsheet file is the primary input or output..."
   Trigger especially when the user references a spreadsheet file by name or path...
   ```

3. **代理决策逻辑**:
   - 代理分析用户请求: "分析 sales_data.xlsx 文件"
   - 识别关键词: "xlsx", "分析", "销售额"
   - 匹配技能触发条件: 电子表格文件作为主要输入
   - 决定使用 xlsx 技能

### 阶段 4: 技能内容读取与指导

**相关文件**:
- `src/copaw/agents/skills/xlsx/SKILL.md` - 完整的技能指导

**技能指导内容**:
1. **使用场景**: 当电子表格文件是主要输入或输出时
2. **技术要求**: 使用 pandas 进行数据分析，openpyxl 进行格式化和公式
3. **工作流程**:
   ```python
   # 1. 使用 pandas 读取数据
   df = pd.read_excel('file.xlsx')

   # 2. 数据分析
   df.head(), df.info(), df.describe()

   # 3. 使用 Excel 公式而非硬编码
   sheet['B10'] = '=SUM(B2:B9)'  # ✅ 正确
   sheet['B10'] = total          # ❌ 错误

   # 4. 重新计算公式
   python scripts/recalc.py output.xlsx
   ```

4. **最佳实践**:
   - 使用专业字体 (Arial, Times New Roman)
   - 零公式错误 (#REF!, #DIV/0! 等)
   - 颜色编码标准 (蓝色: 输入, 黑色: 公式等)

### 阶段 5: 工具调用与执行

**相关文件**:
- `src/copaw/agents/tools/` - 工具定义
- `src/copaw/agents/skills/xlsx/scripts/` - 技能脚本

**执行步骤**:
```python
# 步骤 1: 读取文件
file_content = read_file('sales_data.xlsx')

# 步骤 2: 使用 pandas 分析数据
python_code = """
import pandas as pd
df = pd.read_excel('sales_data.xlsx')
# 计算每月销售额总和
monthly_sales = df.groupby('Month')['Sales'].sum()
print(monthly_sales)
"""
result = execute_python_code(python_code)

# 步骤 3: 创建新的 Excel 文件
python_code = """
from openpyxl import Workbook
wb = Workbook()
ws = wb.active
ws['A1'] = 'Month'
ws['B1'] = 'Total Sales'
# 添加数据...
wb.save('monthly_sales_summary.xlsx')
"""
result = execute_python_code(python_code)

# 步骤 4: 重新计算公式
shell_result = execute_shell_command('python scripts/recalc.py monthly_sales_summary.xlsx')

# 步骤 5: 发送结果给用户
send_file_to_user('monthly_sales_summary.xlsx')
```

### 阶段 6: 脚本执行与错误处理

**相关文件**:
- `src/copaw/agents/skills/xlsx/scripts/recalc.py` - 公式重计算脚本
- `src/copaw/agents/skills/xlsx/scripts/office/` - Office 工具脚本

**recalc.py 工作流程**:
```python
# 1. 检查 LibreOffice 依赖
soffice_cmd = get_soffice_cmd()  # 获取 LibreOffice 命令

# 2. 创建宏文件 (如果需要)
macro_content = """
Sub RecalculateAndSave()
  ThisComponent.calculateAll()
  ThisComponent.store()
  ThisComponent.close(True)
End Sub
"""

# 3. 执行公式重计算
subprocess.run([soffice_cmd, '--headless', '--invisible',
                '--norestore', '--nologo', '--nodefault',
                'macro:///Standard.Module1.RecalculateAndSave(file_path)'])

# 4. 检查错误
wb = load_workbook('output.xlsx')
errors = scan_for_excel_errors(wb)  # 扫描 #REF!, #DIV/0! 等错误

# 5. 返回 JSON 结果
result = {
    "status": "success" if not errors else "errors_found",
    "total_errors": len(errors),
    "error_summary": errors
}
```

### 阶段 7: 结果返回与用户交互

**结果格式**:
```python
# 代理回复消息
response_msg = Msg(
    role="assistant",
    content=[
        {
            "type": "text",
            "text": "已完成数据分析，以下是每月销售额汇总:"
        },
        {
            "type": "text",
            "text": "一月: $10,000\n二月: $12,500\n三月: $15,000\n..."
        },
        {
            "type": "file",
            "source": "monthly_sales_summary.xlsx",
            "filename": "sales_summary.xlsx"
        }
    ]
)
```

## 完整示例: 数据分析请求处理

### 用户请求
"请分析 sales_data.xlsx 文件，计算每个产品的总销售额，并按销售额降序排列"

### CoPaw 处理流程

**步骤 1: 消息处理**
```python
# 下载文件 (如果通过附件发送)
file_path = await download_file('sales_data.xlsx')
# 文件保存到: ~/.copaw/media/sales_data.xlsx
```

**步骤 2: 代理推理**
1. 读取系统提示 (包含 AGENTS.md 指导)
2. 识别 "xlsx" 文件类型 → 触发 xlsx 技能
3. 读取 xlsx 技能的 SKILL.md 内容
4. 根据技能指导制定执行计划

**步骤 3: 技能指导应用**
根据 SKILL.md 的指导:
- 使用 pandas 进行数据分析
- 使用 Excel 公式而非硬编码
- 遵循专业格式标准

**步骤 4: 工具调用序列**
```python
# 1. 读取文件内容
read_file('sales_data.xlsx')

# 2. 执行数据分析 Python 代码
execute_python_code("""
import pandas as pd
df = pd.read_excel('sales_data.xlsx')
product_sales = df.groupby('Product')['Sales'].sum().sort_values(ascending=False)
print(product_sales.to_string())
""")

# 3. 创建汇总报告
execute_python_code("""
from openpyxl import Workbook
wb = Workbook()
ws = wb.active
ws.title = "Product Sales Summary"
ws['A1'] = 'Product'
ws['B1'] = 'Total Sales'
# 添加数据行...
for i, (product, sales) in enumerate(product_sales.items(), start=2):
    ws[f'A{i}'] = product
    ws[f'B{i}'] = sales
    ws[f'C{i}'] = f'=B{i}/SUM(B$2:B${len(product_sales)+1})'  # 百分比公式
wb.save('product_sales_summary.xlsx')
""")

# 4. 重新计算公式
execute_shell_command('python scripts/recalc.py product_sales_summary.xlsx')

# 5. 发送结果
send_file_to_user('product_sales_summary.xlsx')
```

**步骤 5: 错误处理与验证**
```python
# recalc.py 返回结果示例
{
    "status": "success",
    "total_errors": 0,
    "total_formulas": 15,
    "error_summary": {}
}

# 如果有错误
{
    "status": "errors_found",
    "total_errors": 2,
    "error_summary": {
        "#REF!": {
            "count": 1,
            "locations": ["Product Sales Summary!C10"]
        },
        "#DIV/0!": {
            "count": 1,
            "locations": ["Product Sales Summary!C5"]
        }
    }
}
```

**步骤 6: 修复错误并重试**
```python
# 修复 #REF! 错误: 更新无效的单元格引用
# 修复 #DIV/0! 错误: 添加 IFERROR 或检查分母

execute_python_code("""
from openpyxl import load_workbook
wb = load_workbook('product_sales_summary.xlsx')
ws = wb.active
# 修复 C10 的 #REF! 错误
ws['C10'] = '=B10/SUM(B$2:B$20)'  # 更新范围引用
# 修复 C5 的 #DIV/0! 错误
ws['C5'] = '=IFERROR(B5/SUM(B$2:B$20), 0)'  # 添加错误处理
wb.save('product_sales_summary_fixed.xlsx')
""")

# 重新计算
execute_shell_command('python scripts/recalc.py product_sales_summary_fixed.xlsx')
```

## 关键组件与文件

### 1. 核心代理文件
- `src/copaw/agents/react_agent.py` - 主代理类
- `src/copaw/agents/prompt.py` - 系统提示构建
- `src/copaw/agents/utils/message_processing.py` - 消息处理

### 2. 技能管理文件
- `src/copaw/agents/skills_manager.py` - 技能同步与管理
- `src/copaw/agents/skills_hub.py` - 技能中心集成

### 3. 工具定义文件
- `src/copaw/agents/tools/` - 所有工具定义
  - `file_io.py` - 文件读写工具
  - `shell.py` - Shell 命令执行
  - `browser_control.py` - 浏览器控制

### 4. xlsx 技能文件
- `src/copaw/agents/skills/xlsx/SKILL.md` - 技能指导文档
- `src/copaw/agents/skills/xlsx/scripts/recalc.py` - 公式重计算
- `src/copaw/agents/skills/xlsx/scripts/office/` - Office 工具

### 5. 配置文件
- `src/copaw/agents/md_files/zh/AGENTS.md` - 代理行为指导
- `src/copaw/agents/md_files/zh/SOUL.md` - 代理核心身份
- `~/.copaw/AGENTS.md` - 用户自定义代理指导

## 设计模式与架构决策

### 1. 技能作为指导文档
- **设计理念**: 技能不是代码库，而是指导代理如何完成任务的知识库
- **优势**: 灵活、可读、易于维护和扩展
- **实现**: SKILL.md 包含 YAML 元数据和 Markdown 指导

### 2. 工具与技能分离
- **工具**: 基础能力 (文件读写、Shell 执行、Python 执行)
- **技能**: 领域知识 (如何使用工具完成特定任务)
- **组合**: 技能指导代理如何组合使用工具

### 3. 代理自主决策
- **系统提示**: 提供高级指导原则
- **技能触发**: 基于自然语言理解和技能描述
- **执行计划**: 代理自主制定并执行多步计划

### 4. 错误处理与验证
- **公式验证**: recalc.py 检查 Excel 公式错误
- **依赖检查**: 验证 LibreOffice 等外部依赖
- **逐步执行**: 允许中间检查和修复

## 调试与监控

### 日志输出
```bash
# 查看技能注册日志
grep -i "skill" ~/.copaw/logs/copaw.log

# 查看工具调用日志
grep -i "execute" ~/.copaw/logs/copaw.log

# 查看代理推理日志
grep -i "reasoning" ~/.copaw/logs/copaw.log
```

### 技能状态检查
```bash
# 查看已注册技能
copaw skills list

# 查看技能内容
cat ~/.copaw/active_skills/xlsx/SKILL.md | head -50

# 测试技能脚本
python ~/.copaw/active_skills/xlsx/scripts/recalc.py test.xlsx
```

## 扩展与自定义

### 创建自定义技能
```bash
# 1. 创建技能目录
mkdir -p ~/.copaw/customized_skills/my_data_skill
mkdir -p ~/.copaw/customized_skills/my_data_skill/scripts

# 2. 创建 SKILL.md
cat > ~/.copaw/customized_skills/my_data_skill/SKILL.md << 'EOF'
---
name: my_data_skill
description: "Custom data analysis skill for specific business needs"
metadata:
  {
    "copaw":
      {
        "emoji": "📊",
        "requires": {}
      }
  }
---

# My Data Analysis Skill

Specialized analysis for our business data...

## Workflow
1. Load data from specific sources
2. Apply business rules
3. Generate standardized reports
EOF

# 3. 启用技能
copaw skills config
# 或
curl -X POST http://127.0.0.1:8088/api/skills/my_data_skill/enable
```

### 修改现有技能
```bash
# 1. 复制内置技能到自定义目录
cp -r src/copaw/agents/skills/xlsx ~/.copaw/customized_skills/

# 2. 修改 SKILL.md
vim ~/.copaw/customized_skills/xlsx/SKILL.md

# 3. 重新启用技能
copaw skills config
```

## 总结

CoPaw 的技能系统通过以下机制实现智能的任务处理:

1. **自然语言理解**: 代理理解用户请求的意图
2. **技能匹配**: 基于技能描述触发合适的技能
3. **指导执行**: 按照技能文档的指导使用工具
4. **自主规划**: 代理制定并执行多步计划
5. **错误恢复**: 内置验证和修复机制

这种设计使得 CoPaw 能够处理复杂的、多步骤的任务，同时保持系统的灵活性和可扩展性。