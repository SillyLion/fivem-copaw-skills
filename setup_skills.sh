#!/bin/bash

# FiveM CoPaw Skills 目录结构设置脚本

echo "📦 设置 FiveM CoPaw Skills 目录结构..."

# 创建标准技能目录
mkdir -p skills/{database_optimizer,backup_restore,lua_development,resource_creation,
                 documentation_generator,server_start,config_manager,resource_manager,
                 error_debugger,log_analyzer,security_audit,database_optimizer}

echo "✅ 标准技能目录已创建"

# 移动技能文件到对应目录
cp database/database_optimizer.md skills/database_optimizer/SKILL.md 2>/dev/null || true
cp database/backup_restore.md skills/backup_restore/SKILL.md 2>/dev/null || true
cp development/lua_development.md skills/lua_development/SKILL.md 2>/dev/null || true
cp development/resource_creation.md skills/resource_creation/SKILL.md 2>/dev/null || true
cp development/documentation_generator.md skills/documentation_generator/SKILL.md 2>/dev/null || true

echo "✅ 技能文件已移动到标准目录"

# 创建 SKILL.md 模板
cat > skills/TOPIC_GUIDE.md << 'EOF'
# 技能文档模板

## 基本信息
---
name: skill_name
description: "技能描述"
type: tool
requires: []
---

## 功能说明
详细说明技能的功能和用途

## 使用场景
- 场景 1
- 场景 2

## 参数说明
- parameter1: 描述
- parameter2: 描述

## 操作步骤
1. 第一步
2. 第二步

## 示例代码
```lua
-- 示例代码
```

## 相关技能
- related_skill_1
- related_skill_2

## 标签
skill, fivem, five m, ctf, 尚书省