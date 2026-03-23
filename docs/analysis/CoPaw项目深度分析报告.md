# CoPaw 项目深度分析报告

## 概述

CoPaw 是一个**个人 AI 助手**，运行在用户本地环境，通过多个通信渠道（钉钉、飞书、QQ、Discord、iMessage 等）与用户交互，并按照配置执行定时任务。项目的核心能力由 **Skills（技能）** 驱动，内置技能包括定时任务、PDF/Office 处理、新闻摘要、文件读取等，支持自定义技能扩展。所有数据和任务都在用户本地运行，无需第三方托管。

## 项目架构全景图

### 核心目录结构
```
src/copaw/
├── agents/                    # 代理系统核心
│   ├── react_agent.py        # 主代理实现（基于 ReActAgent）
│   ├── memory/               # 记忆管理
│   ├── skills/               # 内置技能
│   ├── tools/                # 内置工具集
│   ├── hooks/                # 钩子系统
│   └── md_files/             # 代理配置文件（中英文）
├── app/                      # Web 服务器
│   ├── _app.py               # FastAPI 应用主入口
│   ├── channels/             # 通信渠道实现
│   ├── crons/                # 定时任务管理
│   ├── mcp/                  # Model Context Protocol
│   ├── routers/              # API 路由
│   └── runner/               # 代理运行器
├── cli/                      # 命令行接口
│   ├── main.py               # CLI 主入口
│   ├── app_cmd.py            # 应用启动命令
│   ├── channels_cmd.py       # 渠道管理命令
│   ├── skills_cmd.py         # 技能管理命令
│   └── ... (其他命令模块)
├── config/                   # 配置管理
│   ├── config.py             # Pydantic 配置模型
│   ├── utils.py              # 配置工具函数
│   └── watcher.py            # 配置热重载监控
├── providers/                # 模型提供商管理
│   ├── registry.py           # 提供商注册表
│   ├── models.py             # 数据模型
│   └── store.py              # 持久化存储
├── envs/                     # 环境变量管理
├── local_models/             # 本地模型支持
├── tokenizer/                # 分词器
├── utils/                    # 通用工具
├── constant.py               # 常量定义
├── __init__.py               # 包初始化
├── __main__.py               # 模块入口
└── __version__.py            # 版本信息
```

## 核心组件深度解析

### 1. 代理系统 (agents/)

#### 1.1 ReactAgent (`react_agent.py`)
**核心类：`CoPawAgent`**，继承自 `agentscope.agent.ReActAgent`，提供：
- **内置工具集成**：shell 执行、文件操作、浏览器使用、桌面截图等
- **动态技能加载**：从工作目录动态加载和注册技能
- **记忆管理**：支持自动压缩和语义搜索
- **钩子系统**：引导钩子和记忆压缩钩子
- **系统命令处理**：支持 `/compact`、`/new` 等命令
- **MCP 客户端集成**：Model Context Protocol 支持

**关键扩展点**：
- 通过 `_create_toolkit()` 添加新工具
- 通过 `_register_skills()` 动态加载技能
- 通过 `_register_hooks()` 添加预处理钩子

#### 1.2 记忆管理 (`memory/`)
- **`CoPawInMemoryMemory`**：扩展的 InMemoryMemory，支持压缩摘要
- **`MemoryManager`**：基于 ReMeFs 的记忆管理器，提供：
  - 消息压缩和摘要生成
  - 语义记忆搜索（向量 + 全文搜索）
  - 记忆文件检索
  - 异步摘要任务管理

#### 1.3 技能系统 (`skills/` 和 `skills_manager.py`)
**三层技能架构**：
1. **内置技能** (`src/copaw/agents/skills/`)：随代码分发的标准技能
2. **定制技能** (`~/.copaw/customized_skills/`)：用户创建的技能
3. **激活技能** (`~/.copaw/active_skills/`)：当前激活的技能副本

**技能结构**：
```
skill_name/
├── SKILL.md                 # 技能说明（必须）
├── references/              # 参考文档（可选）
│   ├── doc1.md
│   └── subdir/
└── scripts/                 # 脚本文件（可选）
    ├── main.py
    └── utils/
```

**技能管理 API** (`SkillService`)：
- `list_all_skills()`：列出所有可用技能
- `create_skill()`：创建新技能
- `enable_skill()`/`disable_skill()`：启用/禁用技能
- `delete_skill()`：删除定制技能

#### 1.4 工具系统 (`tools/`)
**内置工具函数**：
- `execute_shell_command()`：执行 shell 命令
- `read_file()`/`write_file()`/`edit_file()`：文件操作
- `browser_use()`：浏览器自动化
- `desktop_screenshot()`：桌面截图
- `send_file_to_user()`：发送文件给用户
- `get_current_time()`：获取当前时间
- `create_memory_search_tool()`：记忆搜索工具

#### 1.5 钩子系统 (`hooks/`)
- **`BootstrapHook`**：首次交互时检查 BOOTSTRAP.md 引导文件
- **`MemoryCompactionHook`**：当上下文接近满时自动压缩记忆

### 2. 应用服务器 (app/)

#### 2.1 FastAPI 应用 (`_app.py`)
**核心特性**：
- **生命周期管理**：通过 `lifespan` 上下文管理器管理组件
- **组件初始化顺序**：
  1. MCP 客户端管理器
  2. 渠道连接器
  3. 定时任务管理器
  4. 聊天管理器
  5. 配置监控器
- **静态文件服务**：提供 console 前端静态资源
- **SPA 回退路由**：支持前端路由

**依赖的组件**：
- `AgentRunner`：代理运行器
- `ChannelManager`：渠道管理器
- `CronManager`：定时任务管理器
- `MCPClientManager`：MCP 客户端管理器

#### 2.2 渠道系统 (`channels/`)
**支持的渠道**：
- **Console**：控制台输出
- **DingTalk**：钉钉机器人
- **Feishu/Lark**：飞书/字节跳动 Lark
- **Discord**：Discord 机器人
- **iMessage**：苹果消息（仅 macOS）
- **QQ**：QQ 机器人
- **Telegram**：Telegram 机器人

**渠道管理器** (`ChannelManager`)：
- 从配置加载渠道配置
- 管理渠道生命周期
- 处理消息路由和分发
- 支持自定义渠道插件

#### 2.3 定时任务系统 (`crons/`)
- **`CronManager`**：基于 APScheduler 的定时任务管理器
- **`JsonJobRepository`**：JSON 文件存储的作业仓库
- 支持心跳任务、摘要任务等周期性执行

#### 2.4 MCP 集成 (`mcp/`)
**Model Context Protocol** 支持：
- **`MCPClientManager`**：MCP 客户端管理器
- **`MCPConfigWatcher`**：配置热重载监控
- 内置 tavily_search 客户端（需要 TAVILY_API_KEY）

### 3. 配置系统 (config/)

#### 3.1 配置模型 (`config.py`)
**`Config` 根配置**：
```python
class Config(BaseModel):
    channels: ChannelConfig          # 渠道配置
    mcp: MCPConfig                   # MCP 客户端配置
    last_api: LastApiConfig          # 最后使用的 API 地址
    agents: AgentsConfig             # 代理配置
    last_dispatch: LastDispatchConfig # 最后调度信息
    show_tool_details: bool = True   # 是否显示工具详情
```

**渠道配置** (`ChannelConfig`)：
- 每个渠道有独立的配置类（`DingTalkConfig`、`FeishuConfig` 等）
- 支持 `extra="allow"` 用于插件渠道

**代理配置** (`AgentsConfig`)：
- `running.max_iters`：最大推理迭代次数（默认 50）
- `running.max_input_length`：最大输入长度（默认 128K tokens）
- `language`：代理语言（"zh"/"en"）

#### 3.2 配置工具 (`utils.py`)
- `load_config()`：加载配置文件
- `save_config()`：保存配置
- `update_last_dispatch()`：更新最后调度信息
- `ConfigWatcher`：配置文件监控（热重载）

### 4. 模型提供商系统 (providers/)

#### 4.1 提供商注册表 (`registry.py`)
**内置提供商**：
- **DashScope**：阿里云灵积
- **ModelScope**：魔搭社区
- **Ollama**：本地 Ollama
- **llama.cpp**：跨平台本地推理
- **MLX**：Apple Silicon 优化
- **OpenAI Compatible**：自定义 OpenAI 兼容端点

**提供商管理**：
- `PROVIDERS`：全局提供商字典
- `get_provider()`：获取提供商实例
- `get_provider_chat_model()`：获取聊天模型

#### 4.2 模型工厂 (`agents/model_factory.py`)
**`create_model_and_formatter()`**：
- 根据配置创建模型和格式化器
- 支持多种后端和配置选项

### 5. 命令行接口 (cli/)

#### 5.1 命令结构
**主命令组** (`cli/main.py`)：
- `app`：启动应用服务器
- `channels`：渠道管理
- `skills`：技能管理
- `providers` / `models`：提供商管理
- `cron`：定时任务管理
- `env`：环境变量管理
- `init`：初始化配置
- `clean`：清理工作目录
- `uninstall`：卸载

#### 5.2 命令示例
```bash
# 初始化配置
copaw init --defaults

# 启动开发服务器
copaw app --host 127.0.0.1 --port 8088

# 管理技能
copaw skills list
copaw skills enable skill_name
copaw skills create --name my_skill --content "# My Skill\n..."

# 管理渠道
copaw channels list
copaw channels enable dingtalk
```

## 开发扩展指南

### 1. 添加新技能

#### 1.1 创建技能目录结构
```bash
# 在定制技能目录中创建
~/.copaw/customized_skills/my_new_skill/
├── SKILL.md
├── references/
│   └── documentation.md
└── scripts/
    └── process_data.py
```

#### 1.2 SKILL.md 格式
```yaml
---
name: "我的新技能"
description: "这是一个演示技能"
version: "1.0.0"
author: "Your Name"
tags: ["utility", "data"]
---

# 技能名称

技能详细说明...

## 使用方法

1. 第一步
2. 第二步

## 配置选项

- `option1`: 描述...
- `option2`: 描述...
```

#### 1.3 通过 API 创建技能
```python
from copaw.agents.skills_manager import SkillService

SkillService.create_skill(
    name="my_new_skill",
    content="# SKILL.md 内容...",
    references={"documentation.md": "# 参考文档..."},
    scripts={"process_data.py": "def process():\n    pass"},
    overwrite=False
)
```

### 2. 添加新工具

#### 2.1 创建工具函数
```python
# 在 agents/tools/ 目录下创建新模块
from agentscope.tool import tool_function

@tool_function
def my_custom_tool(param1: str, param2: int) -> str:
    """工具描述

    Args:
        param1: 参数1描述
        param2: 参数2描述

    Returns:
        返回结果描述
    """
    # 工具实现
    return f"Processed {param1} with {param2}"
```

#### 2.2 注册工具
在 `CoPawAgent._create_toolkit()` 中添加：
```python
def _create_toolkit(self) -> Toolkit:
    toolkit = Toolkit()
    # 现有工具注册...
    toolkit.register_tool_function(my_custom_tool)
    return toolkit
```

### 3. 添加新渠道

#### 3.1 创建渠道类
```python
# 在 app/channels/ 目录下创建新模块
from .base import BaseChannel

class MyCustomChannel(BaseChannel):
    """自定义渠道实现"""

    def __init__(self, config, process, on_last_dispatch):
        super().__init__(config, process, on_last_dispatch)
        self.channel_key = "mycustom"

    async def start(self):
        """启动渠道连接"""
        # 连接逻辑

    async def stop(self):
        """停止渠道连接"""
        # 清理逻辑

    async def send_message(self, session_id, content, **kwargs):
        """发送消息到渠道"""
        # 发送逻辑
```

#### 3.2 添加渠道配置
在 `config/config.py` 中添加：
```python
class MyCustomChannelConfig(BaseChannelConfig):
    """自定义渠道配置"""
    api_key: str = ""
    webhook_url: str = ""

class ChannelConfig(BaseModel):
    # 现有渠道...
    mycustom: MyCustomChannelConfig = MyCustomChannelConfig()
```

### 4. 添加新模型提供商

#### 4.1 创建提供商类
```python
# 在 providers/ 目录下创建新模块
from .base import BaseProvider

class MyCustomProvider(BaseProvider):
    """自定义模型提供商"""

    provider_key = "mycustom"

    def create_chat_model(self, model_config):
        """创建聊天模型实例"""
        # 返回 ChatModelBase 实例

    def validate_config(self, config):
        """验证配置"""
        # 配置验证逻辑
```

#### 4.2 注册提供商
在 `providers/registry.py` 中注册：
```python
PROVIDERS["mycustom"] = MyCustomProvider()
```

## 开发工作流程

### 1. 环境设置
```bash
# 1. 克隆仓库
git clone <repository-url>
cd CoPaw

# 2. 安装开发依赖
pip install -e ".[dev]"
pre-commit install

# 3. 初始化配置
copaw init --defaults

# 4. 启动开发服务器
copaw app --host 127.0.0.1 --port 8088

# 5. 启动前端控制台（另一终端）
cd console
npm run dev
```

### 2. 测试流程
```bash
# 运行所有测试
pytest

# 运行特定测试
pytest tests/test_react_agent_tool_choice.py

# 带覆盖率测试
pytest --cov

# 跳过慢测试
pytest -m "not slow"
```

### 3. 代码质量
```bash
# 运行 pre-commit 钩子
pre-commit run --all-files

# Python 格式化
black .

# Python 类型检查
mypy .

# Python 代码质量
flake8 .

# 前端格式化
cd console && npm run format
```

## 关键扩展点总结

### 1. 技能系统
- **位置**：`~/.copaw/customized_skills/` 或内置 `src/copaw/agents/skills/`
- **接口**：`SkillService` 类提供完整 CRUD 操作
- **格式**：必须包含 `SKILL.md` 带 YAML front matter

### 2. 工具系统
- **位置**：`src/copaw/agents/tools/`
- **装饰器**：使用 `@tool_function` 装饰器
- **注册**：在 `CoPawAgent._create_toolkit()` 中注册

### 3. 渠道系统
- **基类**：继承 `BaseChannel`
- **配置**：在 `ChannelConfig` 中添加配置类
- **注册**：渠道管理器自动发现

### 4. 模型提供商
- **基类**：继承 `BaseProvider`
- **注册**：在 `PROVIDERS` 字典中注册
- **配置**：通过 `providers.json` 管理

### 5. 钩子系统
- **位置**：`src/copaw/agents/hooks/`
- **接口**：实现 `__call__` 方法
- **注册**：在 `CoPawAgent._register_hooks()` 中注册

## 配置管理

### 1. 工作目录结构
```
~/.copaw/
├── config.json              # 主配置文件
├── active_skills/          # 激活的技能
├── customized_skills/      # 自定义技能
├── custom_channels/        # 自定义渠道
├── models/                 # 本地模型
├── memory/                 # 记忆存储
├── media/                  # 媒体文件
├── jobs.json              # 定时任务
└── chats.json             # 聊天记录
```

### 2. 环境变量
- `COPAW_WORKING_DIR`：覆盖默认工作目录
- `COPAW_ENABLED_CHANNELS`：启用的渠道列表
- `COPAW_LOG_LEVEL`：日志级别（DEBUG, INFO, 等）
- `COPAW_RUNNING_IN_CONTAINER`：容器运行标识
- `DASHSCOPE_API_KEY`：DashScope API 密钥
- `EMBEDDING_API_KEY`：向量嵌入 API 密钥

## 调试技巧

### 1. 日志配置
```python
import logging
logging.basicConfig(level=logging.DEBUG)
```

### 2. 内存调试
```bash
# 查看记忆状态
curl http://localhost:8088/api/memory/status

# 触发记忆压缩
curl -X POST http://localhost:8088/api/memory/compact
```

### 3. 渠道调试
```bash
# 测试渠道连接
copaw channels test dingtalk

# 查看渠道状态
curl http://localhost:8088/api/channels/status
```

## 常见开发场景

### 场景 1：添加数据处理技能
1. 在 `customized_skills/` 创建技能目录
2. 编写 `SKILL.md` 描述技能功能
3. 在 `scripts/` 添加 Python 处理脚本
4. 使用 `copaw skills enable` 启用技能
5. 通过聊天界面测试技能

### 场景 2：集成第三方 API
1. 创建新工具函数封装 API 调用
2. 在技能中引用该工具
3. 配置 API 密钥到环境变量
4. 测试工具调用和错误处理

### 场景 3：自定义用户界面
1. 修改 `console/` 前端代码
2. 添加新的 API 端点到 `app/routers/`
3. 扩展代理能力支持新功能
4. 测试端到端流程

## 最佳实践

1. **技能设计**：保持技能单一职责，提供清晰的文档
2. **错误处理**：所有工具函数应有完善的错误处理
3. **配置分离**：敏感信息使用环境变量，不硬编码
4. **测试覆盖**：为新功能添加单元测试和集成测试
5. **文档更新**：修改代码时同步更新相关文档
6. **向后兼容**：API 变更时考虑现有用户和配置

---

*本文档最后更新：2026-03-03*
*文档位置：`docs/analysis/CoPaw项目深度分析报告.md`*