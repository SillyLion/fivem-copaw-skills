# CoPaw 技能系统使用详解

## 概述

CoPaw 技能系统是一个模块化的工具扩展框架，允许用户通过 Markdown 文档和脚本文件来扩展代理的能力。技能提供了结构化的指导文档和可执行的工具，帮助代理更好地完成特定领域的任务。

## 技能架构

### 技能目录结构

```
~/.copaw/ (工作目录)
├── active_skills/          # 已激活的技能 (运行时使用)
│   ├── file_reader/
│   │   └── SKILL.md
│   └── docx/
│       ├── SKILL.md
│       ├── references/     # 参考文档
│       └── scripts/        # 可执行脚本
├── customized_skills/      # 用户自定义技能
└── builtin_skills/         # 内置技能 (代码中)

src/copaw/agents/skills/    # 源代码中的内置技能
├── file_reader/
│   └── SKILL.md
├── docx/
│   ├── SKILL.md
│   ├── LICENSE.txt
│   └── scripts/
│       ├── accept_changes.py
│       ├── comment.py
│       └── office/
│           ├── helpers/
│           └── pack.py
└── ...
```

### 技能生命周期

1. **内置技能** (`builtin`) - 随 CoPaw 代码一起发布的技能
2. **自定义技能** (`customized`) - 用户创建或从技能中心导入的技能
3. **激活技能** (`active`) - 实际被代理使用的技能

技能通过 `sync_skills_to_working_dir()` 从内置和自定义目录同步到激活目录。

## 技能文件格式

### SKILL.md 文件结构

每个技能必须包含一个 `SKILL.md` 文件，使用 YAML Front Matter 定义元数据：

```markdown
---
name: file_reader
description: "Read and summarize text-based file types only. Prefer read_file for text formats; use execute_shell_command for type detection when needed. PDF/Office/images/archives are handled by other skills."
metadata:
  {
    "copaw":
      {
        "emoji": "📄",
        "requires": {}
      }
  }
---

# File Reader Toolbox

Use this skill when the user asks to read or summarize local text-based files...

## Quick Type Check

Use a type probe before reading:

```bash
file -b --mime-type "/path/to/file"
```

## Text-Based Files (use read_file)

Preferred for: `.txt`, `.md`, `.json`, `.yaml/.yml`, `.csv/.tsv`, `.log`, `.sql`, `ini`, `toml`, `py`, `js`, `html`, `xml` source code.

Steps:

1. Use `read_file` to fetch content.
2. Summarize key sections or show the relevant slice requested by the user.
3. For JSON/YAML, list top-level keys and important fields.
4. For CSV/TSV, show header + first few rows, then summarize columns.
```

### YAML Front Matter 字段

- `name`: 技能名称 (必须)
- `description`: 技能描述 (必须)
- `metadata`: 元数据，包含 `copaw.emoji` 和 `copaw.requires` 等

## 技能目录结构

### 标准结构

```
skill_name/
├── SKILL.md                    # 技能主文档 (必须)
├── references/                 # 参考文档目录 (可选)
│   ├── doc1.md
│   ├── examples/
│   │   └── example1.py
│   └── data/
│       └── sample.json
└── scripts/                    # 脚本目录 (可选)
    ├── script1.py
    ├── utils/
    │   └── helper.py
    └── config/
        └── settings.yaml
```

### 文件树表示

技能管理器使用嵌套字典表示目录树：
- 文件: `{filename: None}` (读取时) 或 `{filename: "content"}` (创建时)
- 目录: `{dirname: {nested_structure}}`

示例：
```python
{
    "file.txt": None,
    "subdir": {
        "nested.py": None,
        "deeper": {
            "file.sh": None
        }
    }
}
```

## 技能管理

### 命令行管理

```bash
# 查看所有技能
copaw skills list

# 交互式配置技能
copaw skills config

# 在初始化时配置技能
copaw init
```

### API 管理

```bash
# 查看所有技能 (包括状态)
curl http://127.0.0.1:8088/api/skills

# 查看已激活的技能
curl http://127.0.0.1:8088/api/skills/available

# 启用技能
curl -X POST http://127.0.0.1:8088/api/skills/file_reader/enable

# 禁用技能
curl -X POST http://127.0.0.1:8088/api/skills/file_reader/disable

# 批量启用技能
curl -X POST http://127.0.0.1:8088/api/skills/batch-enable \
  -H "Content-Type: application/json" \
  -d '["file_reader", "pdf", "docx"]'

# 创建自定义技能
curl -X POST http://127.0.0.1:8088/api/skills \
  -H "Content-Type: application/json" \
  -d '{
    "name": "my_custom_skill",
    "content": "---\nname: my_custom_skill\ndescription: My custom skill\n---\n# My Skill\n...",
    "references": {"doc.md": "# Documentation"},
    "scripts": {"script.py": "print(\"hello\")"}
  }'
```

## 技能中心 (Hub)

### 从技能中心导入技能

CoPaw 支持从多个技能中心导入技能：

1. **ClawHub** (`clawhub.ai`) - 官方技能中心
2. **skills.sh** - GitHub 托管的技能
3. **GitHub** - 直接 GitHub 仓库
4. **SkillsMP** (`skillsmp.com`) - 技能市场

```bash
# 搜索技能
curl "http://127.0.0.1:8088/api/skills/hub/search?q=pdf&limit=10"

# 从技能中心导入
curl -X POST http://127.0.0.1:8088/api/skills/hub/install \
  -H "Content-Type: application/json" \
  -d '{
    "bundle_url": "https://clawhub.ai/skills/pdf-reader",
    "version": "v1.0.0",
    "enable": true,
    "overwrite": false
  }'
```

### 支持的 URL 格式

```bash
# ClawHub
https://clawhub.ai/skills/pdf-reader

# skills.sh
https://skills.sh/owner/repo/skill-name

# GitHub
https://github.com/owner/repo/tree/main/skills/skill-name
https://github.com/owner/repo/blob/main/SKILL.md

# SkillsMP
https://skillsmp.com/skills/openclaw-openclaw-skills-himalaya-skill-md
```

## 技能在代理中的使用

### 技能注册流程

1. **初始化检查**: `ensure_skills_initialized()` 确保技能已初始化
2. **获取激活目录**: `get_active_skills_dir()` 获取激活技能目录
3. **列出可用技能**: `list_available_skills()` 获取激活的技能列表
4. **注册到工具包**: `toolkit.register_agent_skill(str(skill_dir))`

### 代码示例

```python
# src/copaw/agents/react_agent.py
def _register_skills(self, toolkit: Toolkit) -> None:
    """Load and register skills from working directory."""
    # Check skills initialization
    ensure_skills_initialized()

    working_skills_dir = get_active_skills_dir()
    available_skills = list_available_skills()

    for skill_name in available_skills:
        skill_dir = working_skills_dir / skill_name
        if skill_dir.exists():
            try:
                toolkit.register_agent_skill(str(skill_dir))
                logger.debug("Registered skill: %s", skill_name)
            except Exception as e:
                logger.error("Failed to register skill '%s': %s", skill_name, e)
```

### 代理如何使用技能

当代理需要执行特定任务时：

1. **技能选择**: 代理根据用户请求和技能描述选择合适的技能
2. **技能指导**: 代理读取 `SKILL.md` 内容获取任务指导
3. **工具调用**: 代理使用技能中描述的适当工具
4. **脚本执行**: 如果需要，代理可以执行技能中的脚本

## 内置技能示例

### 1. 文件阅读器 (`file_reader`)

**用途**: 读取和总结文本文件

**SKILL.md 关键内容**:
- 支持的文件类型: `.txt`, `.md`, `.json`, `.yaml`, `.csv`, `.log` 等
- 使用 `read_file` 工具读取内容
- 对于大文件，使用 `tail -n 200` 查看尾部
- 不处理 PDF/Office/图像/音视频文件

### 2. DOCX 处理器 (`docx`)

**用途**: 处理 Word 文档

**目录结构**:
```
docx/
├── SKILL.md
├── LICENSE.txt
└── scripts/
    ├── accept_changes.py
    ├── comment.py
    └── office/
        ├── helpers/
        │   ├── merge_runs.py
        │   └── simplify_redlines.py
        ├── pack.py
        ├── soffice.py
        ├── unpack.py
        └── validate.py
```

**功能**:
- 文档转换 (docx ↔ markdown)
- 修订接受
- 注释处理
- 文档验证

### 3. PDF 处理器 (`pdf`)

**用途**: 处理 PDF 文档

**功能**:
- PDF 文本提取
- PDF 转换
- PDF 合并/拆分

### 4. 浏览器可见 (`browser_visible`)

**用途**: 控制可见浏览器

**功能**:
- 网页导航
- 元素交互
- 截图
- 表单填写

### 5. 定时任务 (`cron`)

**用途**: 管理定时任务

**功能**:
- 创建/删除定时任务
- 任务状态管理
- 任务执行

## 创建自定义技能

### 方法 1: 使用 CLI

```bash
# 通过 API 创建
curl -X POST http://127.0.0.1:8088/api/skills \
  -H "Content-Type: application/json" \
  -d '{
    "name": "my_skill",
    "content": "---\nname: my_skill\ndescription: My custom skill for processing data\n---\n# My Skill\n\nThis skill helps process data files...",
    "references": {
      "examples": {
        "sample.py": "print(\"Example script\")",
        "data": {
          "config.json": "{\"key\": \"value\"}"
        }
      }
    },
    "scripts": {
      "process.py": "import json\n\ndef process(data):\n    return json.loads(data)",
      "utils": {
        "helpers.py": "def helper():\n    return \"help\""
      }
    }
  }'
```

### 方法 2: 手动创建目录

```bash
# 创建技能目录
mkdir -p ~/.copaw/customized_skills/my_skill
mkdir -p ~/.copaw/customized_skills/my_skill/references
mkdir -p ~/.copaw/customized_skills/my_skill/scripts

# 创建 SKILL.md
cat > ~/.copaw/customized_skills/my_skill/SKILL.md << 'EOF'
---
name: my_skill
description: "My custom skill for processing data"
metadata:
  {
    "copaw":
      {
        "emoji": "🔧",
        "requires": {}
      }
  }
---

# My Skill

This skill helps process data files...

## Usage

1. First step...
2. Second step...

## Examples

```python
print("Example code")
```
EOF

# 创建参考文件
echo "# Documentation" > ~/.copaw/customized_skills/my_skill/references/doc.md

# 创建脚本
cat > ~/.copaw/customized_skills/my_skill/scripts/process.py << 'EOF'
import json

def process_data(file_path):
    with open(file_path, 'r') as f:
        data = json.load(f)
    return data
EOF

# 启用技能
copaw skills config
# 或使用 API
curl -X POST http://127.0.0.1:8088/api/skills/my_skill/enable
```

### 方法 3: 使用 Python API

```python
from copaw.agents.skills_manager import SkillService

# 创建技能
success = SkillService.create_skill(
    name="my_skill",
    content="""---
name: my_skill
description: My custom skill
---

# My Skill
...""",
    references={
        "doc.md": "# Documentation",
        "examples": {
            "sample.py": "print('example')"
        }
    },
    scripts={
        "process.py": "def process():\n    return 'processed'"
    }
)

if success:
    # 启用技能
    SkillService.enable_skill("my_skill")
```

## 技能开发最佳实践

### 1. 清晰的文档

- **明确范围**: 清楚定义技能处理什么，不处理什么
- **步骤指导**: 提供具体的操作步骤
- **示例代码**: 包含可运行的代码示例
- **错误处理**: 描述常见的错误和解决方法

### 2. 模块化设计

- **单一职责**: 每个技能专注于一个特定领域
- **依赖明确**: 在 metadata 中声明依赖
- **可测试**: 提供测试脚本或示例

### 3. 安全性考虑

- **输入验证**: 验证用户输入
- **路径安全**: 防止路径遍历攻击
- **权限最小化**: 使用最小必要权限
- **沙箱执行**: 考虑在沙箱中执行脚本

### 4. 用户体验

- **友好的错误信息**: 提供有用的错误提示
- **进度反馈**: 长时间操作时提供进度反馈
- **结果格式化**: 格式化输出以便阅读

## 故障排除

### 常见问题

1. **技能未加载**
   - 检查技能是否在 `active_skills` 目录中
   - 检查 `SKILL.md` 文件是否存在且格式正确
   - 查看代理日志中的技能注册信息

2. **技能注册失败**
   - 检查技能目录权限
   - 检查 YAML Front Matter 格式
   - 查看错误日志

3. **技能中心导入失败**
   - 检查网络连接
   - 检查 URL 格式
   - 检查 GitHub API 速率限制

### 调试技能

```bash
# 查看技能目录
ls -la ~/.copaw/active_skills/

# 查看技能内容
cat ~/.copaw/active_skills/file_reader/SKILL.md

# 查看代理日志中的技能注册
grep -i "skill" ~/.copaw/logs/copaw.log

# 测试技能 API
curl http://127.0.0.1:8088/api/skills/available | jq .
```

## 高级功能

### 技能文件访问

```bash
# 访问技能文件
curl "http://127.0.0.1:8088/api/skills/docx/files/builtin/scripts/accept_changes.py"

# 访问自定义技能文件
curl "http://127.0.0.1:8088/api/skills/my_skill/files/customized/references/doc.md"
```

### 技能同步

```python
from copaw.agents.skills_manager import (
    sync_skills_to_working_dir,
    sync_skills_from_active_to_customized
)

# 同步所有技能到激活目录
synced, skipped = sync_skills_to_working_dir()

# 从激活目录同步到自定义目录
synced, skipped = sync_skills_from_active_to_customized()
```

### 技能树操作

```python
from copaw.agents.skills_manager import _build_directory_tree, _create_files_from_tree

# 构建目录树
tree = _build_directory_tree(Path("skill_dir"))

# 从树创建文件
_create_files_from_tree(Path("target_dir"), tree)
```

## 总结

CoPaw 技能系统提供了一个强大的扩展框架：

1. **模块化**: 每个技能是独立的模块
2. **可扩展**: 支持自定义技能和技能中心导入
3. **结构化**: 统一的目录结构和文档格式
4. **易管理**: 提供 CLI 和 API 进行管理
5. **安全**: 内置安全检查和权限控制

通过技能系统，用户可以轻松扩展 CoPaw 代理的能力，适应各种特定领域的需求。