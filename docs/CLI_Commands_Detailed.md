# CoPaw CLI 命令详解

## 概述

CoPaw CLI 是一个基于 Click 框架的命令行工具，提供了完整的 CoPaw 系统管理功能。所有命令都通过 `copaw` 命令调用，主要功能包括：

1. **应用管理** - 启动和运行 CoPaw 服务器
2. **配置管理** - 初始化、配置和查看系统设置
3. **通道管理** - 配置和管理各种通信通道
4. **模型管理** - 配置和管理 LLM 模型提供者
5. **技能管理** - 启用和禁用技能
6. **定时任务管理** - 管理 cron 定时任务
7. **聊天管理** - 管理聊天会话
8. **环境变量管理** - 设置环境变量
9. **系统维护** - 清理和卸载

## 目录结构

```
src/copaw/cli/
├── main.py              # CLI 主入口，命令注册
├── utils.py             # 交互式提示工具函数
├── http.py              # HTTP 客户端工具
├── app_cmd.py           # 应用启动命令
├── init_cmd.py          # 初始化配置命令
├── channels_cmd.py      # 通道管理命令
├── providers_cmd.py     # 模型提供者管理命令
├── skills_cmd.py        # 技能管理命令
├── cron_cmd.py          # 定时任务管理命令
├── chats_cmd.py         # 聊天管理命令
├── env_cmd.py           # 环境变量管理命令
├── clean_cmd.py         # 清理工作目录命令
└── uninstall_cmd.py     # 卸载命令
```

## 详细命令说明

### 1. 应用启动命令 (`copaw app`)

**文件**: `app_cmd.py`

启动 CoPaw FastAPI 应用服务器。

**命令选项**:
- `--host`: 绑定主机地址 (默认: 127.0.0.1)
- `--port`: 绑定端口 (默认: 8088)
- `--reload`: 启用自动重载 (仅开发模式)
- `--workers`: 工作进程数 (默认: 1)
- `--log-level`: 日志级别 (critical, error, warning, info, debug, trace)
- `--hide-access-paths`: 隐藏指定路径的访问日志 (可重复使用)

**示例**:
```bash
# 启动开发服务器
copaw app --host 127.0.0.1 --port 8088 --reload

# 启动生产服务器
copaw app --host 0.0.0.0 --port 80 --workers 4

# 启用调试日志
copaw app --log-level debug
```

### 2. 初始化命令 (`copaw init`)

**文件**: `init_cmd.py`

交互式创建 CoPaw 工作目录和配置文件。

**命令选项**:
- `--force`: 覆盖现有配置文件
- `--defaults`: 使用默认值，不进行交互式提示
- `--accept-security`: 跳过安全确认 (与 `--defaults` 一起使用)

**初始化流程**:
1. **安全警告** - 显示安全注意事项并要求确认
2. **心跳配置** - 设置心跳间隔、目标通道和活跃时间
3. **工具详情显示** - 配置是否在通道消息中显示工具调用详情
4. **语言选择** - 选择 MD 文件语言 (zh/en)
5. **通道配置** - 配置 iMessage/Discord/DingTalk/Feishu/QQ/Console 等通道
6. **LLM 提供者配置** - 配置模型提供者和激活模型
7. **技能配置** - 启用/禁用技能
8. **环境变量配置** - 设置环境变量
9. **MD 文件复制** - 复制语言特定的 Markdown 文件
10. **HEARTBEAT.md 创建** - 创建心跳查询文件

**示例**:
```bash
# 交互式初始化
copaw init

# 使用默认值快速初始化 (适合脚本/Docker)
copaw init --defaults --accept-security
```

### 3. 通道管理命令 (`copaw channels`)

**文件**: `channels_cmd.py`

管理通信通道的配置。

**子命令**:
- `list` - 显示当前通道配置
- `config` - 交互式配置通道
- `install <key>` - 安装自定义通道到工作目录
- `add <key>` - 安装通道并添加到配置
- `remove <key>` - 移除自定义通道

**支持的通道类型**:
- `imessage` - iMessage (macOS)
- `discord` - Discord
- `dingtalk` - 钉钉
- `feishu` - 飞书
- `qq` - QQ
- `console` - 控制台

**示例**:
```bash
# 查看所有通道配置
copaw channels list

# 交互式配置通道
copaw channels config

# 安装自定义通道
copaw channels install my_custom_channel

# 添加并配置 Discord 通道
copaw channels add discord --configure
```

### 4. 模型管理命令 (`copaw models`)

**文件**: `providers_cmd.py`

管理 LLM 模型提供者和模型。

**子命令**:
- `list` - 显示所有提供者和配置
- `config` - 交互式配置提供者和激活模型
- `config-key <provider_id>` - 配置提供者的 API 密钥
- `set-llm` - 交互式设置激活的 LLM 模型
- `add-provider <provider_id>` - 添加自定义提供者
- `remove-provider <provider_id>` - 移除自定义提供者
- `add-model <provider_id>` - 添加模型到提供者
- `remove-model <provider_id>` - 从提供者移除模型
- `download <repo_id>` - 下载本地模型 (llamacpp/mlx)
- `local` - 列出已下载的本地模型
- `remove-local <model_id>` - 移除本地模型
- `ollama-pull <model_name>` - 下载 Ollama 模型
- `ollama-list` - 列出 Ollama 模型
- `ollama-remove <model_name>` - 移除 Ollama 模型

**支持的提供者类型**:
- **云端提供者**: DashScope, ModelScope, OpenAI, Azure OpenAI, Anthropic, DeepSeek
- **本地提供者**: llama.cpp, MLX (Apple Silicon)
- **Ollama**: 本地 Ollama 服务

**示例**:
```bash
# 查看所有提供者
copaw models list

# 交互式配置
copaw models config

# 配置 OpenAI API 密钥
copaw models config-key openai

# 下载本地模型
copaw models download TheBloke/Mistral-7B-Instruct-v0.2-GGUF

# 下载 Ollama 模型
copaw models ollama-pull mistral:7b
```

### 5. 技能管理命令 (`copaw skills`)

**文件**: `skills_cmd.py`

管理 CoPaw 技能。

**子命令**:
- `list` - 显示所有技能及其状态
- `config` - 交互式配置技能 (启用/禁用)

**技能来源**:
- `builtin` - 内置技能
- `active` - 已启用的技能
- `customized` - 自定义技能

**示例**:
```bash
# 查看所有技能
copaw skills list

# 交互式配置技能
copaw skills config
```

### 6. 定时任务管理命令 (`copaw cron`)

**文件**: `cron_cmd.py`

通过 HTTP API 管理定时任务。

**子命令**:
- `list` - 列出所有定时任务
- `get <job_id>` - 获取任务详情
- `state <job_id>` - 获取任务运行状态
- `create` - 创建新任务
- `delete <job_id>` - 删除任务
- `pause <job_id>` - 暂停任务
- `resume <job_id>` - 恢复任务
- `run <job_id>` - 立即运行任务

**任务类型**:
- `text` - 发送固定文本到通道
- `agent` - 发送问题给代理并将回复发送到通道

**示例**:
```bash
# 列出所有任务
copaw cron list

# 创建每天 9:00 发送消息的任务
copaw cron create \
  --type text \
  --name "Morning Reminder" \
  --cron "0 9 * * *" \
  --channel console \
  --target-user user1 \
  --target-session session1 \
  --text "Good morning!"

# 立即运行任务
copaw cron run <job_id>
```

### 7. 聊天管理命令 (`copaw chats`)

**文件**: `chats_cmd.py`

通过 HTTP API 管理聊天会话。

**子命令**:
- `list` - 列出所有聊天 (可按用户或通道过滤)
- `get <chat_id>` - 获取聊天详情
- `create` - 创建新聊天
- `update <chat_id>` - 更新聊天名称
- `delete <chat_id>` - 删除聊天

**示例**:
```bash
# 列出所有聊天
copaw chats list

# 按用户过滤
copaw chats list --user-id alice

# 创建新聊天
copaw chats create --session-id "discord:alice" --user-id alice --name "My Chat"
```

### 8. 环境变量管理命令 (`copaw env`)

**文件**: `env_cmd.py`

管理工作目录中的环境变量。

**子命令**:
- `list` - 列出所有环境变量
- `set <key> <value>` - 设置环境变量
- `delete <key>` - 删除环境变量

**示例**:
```bash
# 列出环境变量
copaw env list

# 设置环境变量
copaw env set OPENAI_API_KEY sk-xxx

# 删除环境变量
copaw env delete OPENAI_API_KEY
```

### 9. 清理命令 (`copaw clean`)

**文件**: `clean_cmd.py`

清理 CoPaw 工作目录。

**命令选项**:
- `--yes` - 不提示确认
- `--dry-run` - 仅显示将要删除的内容，不实际删除

**示例**:
```bash
# 交互式清理
copaw clean

# 强制清理
copaw clean --yes

# 预览将要删除的内容
copaw clean --dry-run
```

### 10. 卸载命令 (`copaw uninstall`)

**文件**: `uninstall_cmd.py`

卸载 CoPaw 环境和 CLI 包装器。

**命令选项**:
- `--purge` - 同时删除所有数据 (配置、聊天、模型等)
- `--yes` - 不提示确认

**示例**:
```bash
# 卸载但保留数据
copaw uninstall

# 完全卸载 (删除所有数据)
copaw uninstall --purge --yes
```

## 交互式工具函数 (`utils.py`)

提供统一的交互式提示功能，确保 CLI 命令的用户体验一致。

**主要函数**:
- `prompt_confirm(question, default=False)` - 是/否确认提示
- `prompt_path(label, default="")` - 文件路径提示 (带存在性检查)
- `prompt_choice(question, options, default=None)` - 单选提示
- `prompt_select(question, options, default=None)` - 带标签的单选提示
- `prompt_checkbox(question, options, checked=None, select_all_option=True)` - 多选复选框提示

## HTTP 客户端工具 (`http.py`)

为需要与 CoPaw API 交互的命令提供统一的 HTTP 客户端。

**主要功能**:
- `client(base_url)` - 创建带 `/api` 前缀的 HTTP 客户端
- `print_json(data)` - 格式化输出 JSON 数据

## 全局选项

所有命令都支持以下全局选项:
- `--host` - API 主机地址
- `--port` - API 端口
- `-h, --help` - 显示帮助信息

主机和端口会从上次运行的配置中读取，如果没有提供则使用默认值。

## 使用示例

### 完整设置流程

```bash
# 1. 初始化配置
copaw init

# 2. 配置模型提供者
copaw models config

# 3. 配置通道
copaw channels config

# 4. 配置技能
copaw skills config

# 5. 启动服务器
copaw app --host 0.0.0.0 --port 8088
```

### 快速开发流程

```bash
# 使用默认值快速初始化
copaw init --defaults --accept-security

# 启动开发服务器 (带热重载)
copaw app --reload --log-level debug

# 在另一个终端中测试 API
copaw chats list
copaw cron list
```

### 生产部署流程

```bash
# 交互式配置
copaw init

# 启动生产服务器
copaw app --host 0.0.0.0 --port 80 --workers 4

# 设置定时任务
copaw cron create --type agent --name "Daily Digest" --cron "0 18 * * *" ...
```

## 设计特点

1. **一致性**: 所有命令使用统一的交互式提示和输出格式
2. **安全性**: 敏感信息 (API 密钥) 使用掩码显示
3. **灵活性**: 支持交互式和脚本化两种使用方式
4. **可扩展性**: 模块化设计，易于添加新命令
5. **用户体验**: 提供详细的帮助信息和示例

## 注意事项

1. **安全警告**: `copaw init` 命令会显示安全警告，强调 CoPaw 的权限边界
2. **数据持久化**: 配置和数据存储在 `~/.copaw` 目录中
3. **API 依赖**: `cron` 和 `chats` 命令需要 CoPaw 服务器正在运行
4. **平台兼容性**: 部分通道 (如 iMessage) 仅支持特定平台