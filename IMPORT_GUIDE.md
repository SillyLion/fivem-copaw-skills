# FiveM 技能包导入指南

## 📦 技能包内容

本技能包包含 **12 个专业技能**，涵盖 FiveM 服务器运维、开发和故障排查的各个方面。

### 技能分类

#### 🖥️ 服务器运维 (3个)
- **server_start** - 服务器启动管理
- **resource_manager** - 资源管理器
- **config_manager** - 配置文件管理

#### 💻 开发 (3个)
- **lua_development** - Lua 脚本开发
- **resource_creation** - 资源创建向导
- **documentation_generator** - 文档生成器

#### 🔍 故障排查 (2个)
- **error_debugger** - 错误调试器
- **log_analyzer** - 日志分析器

#### 🔒 安全 (1个)
- **security_audit** - 安全审计

#### 💾 数据库 (2个)
- **database_optimizer** - 数据库优化器
- **backup_restore** - 备份与恢复

#### ⚡ 性能优化 (1个)
- **performance_monitor** - 性能监控器

---

## 🚀 导入方法

⚠️ **重要**: CoPaw 只支持从 URL 导入技能，支持的来源：
- https://skills.sh/
- https://clawhub.ai/
- https://skillsmp.com/
- https://github.com/

### 方法 1: 从 GitHub 导入（推荐）

#### 步骤 1: 发布到 GitHub

1. **创建 GitHub 仓库**
   ```bash
   # 在 GitHub 上创建新仓库，例如: your-username/fivem-copaw-skills
   ```

2. **初始化并推送**
   ```bash
   cd d:/CoPaw/fivem_skills
   git init
   git add .
   git commit -m "Initial commit: FiveM CoPaw Skills"
   git branch -M main
   git remote add origin https://github.com/your-username/fivem-copaw-skills.git
   git push -u origin main
   ```

#### 步骤 2: 通过 CoPaw 导入

```bash
cd d:/CoPaw/venv/Scripts

# 导入整个技能包
./copaw.exe skills import https://github.com/your-username/fivem-copaw-skills

# 或导入单个技能
./copaw.exe skills import https://github.com/your-username/fivem-copaw-skills/tree/main/security/security_audit.json
```

### 方法 2: 发布到 skills.sh

1. 访问 https://skills.sh/
2. 注册账号并创建技能
3. 上传技能 JSON 文件
4. 使用生成的 URL 导入：
   ```bash
   ./copaw.exe skills import https://skills.sh/your-username/fivem-skills/security-audit
   ```

### 方法 3: 临时本地测试（不推荐）

如果只是临时测试，可以启动本地 HTTP 服务器：

```bash
cd d:/CoPaw/fivem_skills
python -m http.server 8000

# 然后在另一个终端导入
cd d:/CoPaw/venv/Scripts
./copaw.exe skills import http://localhost:8000/security/security_audit.json
```

---

## 🏛️ 三省六部技能分配

### 中书省（决策层）
**角色**: 策略制定和规划
- 使用所有技能进行需求分析和方案制定
- 不直接执行具体技能

### 门下省（审核层）

#### 给事中·审核官 (reviewer)
- ✅ security_audit
- ✅ log_analyzer
- ✅ error_debugger

#### 门下侍郎·验证官 (validator)
- ✅ error_debugger
- ✅ log_analyzer

### 尚书省（执行层）

#### 吏部尚书·人事协调官 (personnel_minister)
- ✅ resource_manager
- ✅ config_manager

#### 户部尚书·资源管理官 (finance_minister)
- ✅ database_optimizer
- ✅ performance_monitor

#### 礼部尚书·内容创作官 (ritual_minister)
- ✅ documentation_generator

#### 兵部尚书·执行指挥官 (military_minister)
- ✅ server_start
- ✅ lua_development

#### 刑部尚书·质量监察官 (justice_minister)
- ✅ error_debugger
- ✅ log_analyzer
- ✅ security_audit

#### 工部尚书·工程实施官 (works_minister)
- ✅ resource_creation
- ✅ backup_restore

---

## 📝 配置示例

在 `~/.copaw/config.json` 中添加技能配置：

```json
{
  "agents": {
    "multi_agent": {
      "agents": {
        "military_minister": {
          "skills": [
            "fivem_server_start",
            "fivem_lua_development"
          ]
        },
        "finance_minister": {
          "skills": [
            "fivem_database_optimizer",
            "fivem_performance_monitor"
          ]
        }
      }
    }
  }
}
```

---

## 🎯 使用场景示例

### 场景 1: 开发新资源

```
用户: "帮我创建一个新的 ESX 商店资源"

工作流:
1. 中书令 (policy_maker) - 分析需求
2. 工部尚书 (works_minister) - 使用 resource_creation 创建结构
3. 兵部尚书 (military_minister) - 使用 lua_development 编写代码
4. 给事中 (reviewer) - 使用 security_audit 审核安全
5. 礼部尚书 (ritual_minister) - 使用 documentation_generator 生成文档
```

### 场景 2: 服务器故障排查

```
用户: "服务器出现 SCRIPT ERROR，帮我排查"

工作流:
1. 门下侍郎 (validator) - 使用 log_analyzer 分析日志
2. 门下侍郎 (validator) - 使用 error_debugger 诊断错误
3. 户部尚书 (finance_minister) - 使用 performance_monitor 检查性能
4. 兵部尚书 (military_minister) - 实施修复
```

### 场景 3: 数据库优化

```
用户: "数据库查询很慢，需要优化"

工作流:
1. 户部尚书 (finance_minister) - 使用 database_optimizer 分析
2. 工部尚书 (works_minister) - 使用 backup_restore 备份
3. 户部尚书 (finance_minister) - 执行优化
4. 给事中 (reviewer) - 验证优化效果
```

---

## ✅ 验证清单

导入后请检查：

- [ ] 所有 12 个技能文件已复制到正确位置
- [ ] skills_index.json 可以正常读取
- [ ] CoPaw 可以识别技能（`copaw skills list`）
- [ ] 技能已分配给对应的 agent
- [ ] 测试至少一个技能的执行

---

## 🔧 故障排除

### 问题 1: 技能无法识别
**解决方案**: 检查文件路径和 JSON 格式是否正确

### 问题 2: Agent 无法调用技能
**解决方案**: 确认 config.json 中已为 agent 分配技能

### 问题 3: 技能执行失败
**解决方案**: 检查技能所需的参数是否完整

---

## 📞 支持

如有问题，请查看：
- CoPaw 文档: https://copaw.agentscope.io/docs
- 技能包 README: d:/CoPaw/fivem_skills/README.md
- 技能索引: d:/CoPaw/fivem_skills/skills_index.json

---

**版本**: 1.0.0
**最后更新**: 2026-03-07
**兼容性**: CoPaw 1.0+
