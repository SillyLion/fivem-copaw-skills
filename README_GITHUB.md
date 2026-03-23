# FiveM CoPaw Skills

🏛️ 基于三省六部制的 FiveM 服务器运维和开发技能包，专为 CoPaw 多 Agent 系统设计。

## 📦 包含技能

### 🖥️ 服务器运维
- **server_start** - 服务器启动管理
- **resource_manager** - 资源管理器
- **config_manager** - 配置文件管理

### 💻 开发
- **lua_development** - Lua 脚本开发
- **resource_creation** - 资源创建向导
- **documentation_generator** - 文档生成器

### 🔍 故障排查
- **error_debugger** - 错误调试器
- **log_analyzer** - 日志分析器

### 🔒 安全
- **security_audit** - 安全审计

### 💾 数据库
- **database_optimizer** - 数据库优化器
- **backup_restore** - 备份与恢复

### ⚡ 性能优化
- **performance_monitor** - 性能监控器

## 🚀 快速开始

### 导入到 CoPaw

```bash
# 导入整个技能包
copaw skills import https://github.com/YOUR_USERNAME/fivem-copaw-skills

# 或导入单个技能
copaw skills import https://github.com/YOUR_USERNAME/fivem-copaw-skills/tree/main/security/security_audit.json
```

### 配置三省六部

技能已按照三省六部架构分配：

- **中书省（决策层）**: 策略分析和规划
- **门下省（审核层）**: 安全审计、错误调试、日志分析
- **尚书省（执行层）**:
  - 吏部 → 资源和配置管理
  - 户部 → 数据库和性能优化
  - 礼部 → 文档生成
  - 兵部 → 服务器启动和代码开发
  - 刑部 → 质量监察和调试
  - 工部 → 资源创建和备份

详见 [IMPORT_GUIDE.md](./IMPORT_GUIDE.md)

## 📖 文档

- [导入指南](./IMPORT_GUIDE.md) - 详细的导入和配置说明
- [技能索引](./skills_index.json) - 完整的技能映射和工作流

## 🏛️ 三省六部架构

本技能包采用中国古代三省六部制度作为多 Agent 协作架构：

```
用户请求
    ↓
【中书省】制定策略 (policy_maker, strategist)
    ↓
【门下省】审核验证 (reviewer, validator)
    ↓
【尚书省】六部执行
    ├─ 吏部: 资源协调
    ├─ 户部: 性能优化
    ├─ 礼部: 文档创作
    ├─ 兵部: 代码执行
    ├─ 刑部: 质量监察
    └─ 工部: 工程实施
    ↓
反馈循环（最多3轮）
    ↓
最终交付
```

## 🎯 使用场景

### 开发新资源
```
中书令 → 工部尚书 → 兵部尚书 → 给事中 → 礼部尚书
(分析) → (创建结构) → (编写代码) → (安全审计) → (生成文档)
```

### 故障排查
```
门下侍郎 → 门下侍郎 → 户部尚书 → 兵部尚书
(日志分析) → (错误诊断) → (性能检查) → (实施修复)
```

### 数据库优化
```
户部尚书 → 工部尚书 → 户部尚书 → 给事中
(性能分析) → (数据备份) → (执行优化) → (验证效果)
```

## 🤝 贡献

欢迎提交 Pull Request 添加新技能或改进现有技能！

## 📄 许可证

MIT License

## 🔗 相关链接

- [CoPaw 官方文档](https://copaw.agentscope.io/docs)
- [FiveM 官方文档](https://docs.fivem.net/)
- [AgentScope](https://github.com/modelscope/agentscope)

---

**版本**: 1.0.0
**兼容性**: CoPaw 1.0+
**最后更新**: 2026-03-07
