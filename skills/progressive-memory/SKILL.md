---
name: progressive-memory
description: "渐进式披露记忆协议（Progressive Memory Protocol）。让 Agent 按需、逐层、受控地加载群聊记忆。触发条件：(1) 用户消息涉及群聊/项目/团队协作场景，(2) Agent 需要访问群聊历史记忆，(3) 跨会话恢复时需要加载之前群聊上下文。不适用：单次、无群聊场景的标准问答。"
---

# Progressive Memory — 渐进式披露记忆工程

本技能定义了一套**强制披露协议**，用于 Agent 在群聊中受控访问记忆层。

## 架构概述

```
memory/
└── groups/
    ├── {group_id}.md       # L0: 群聊宪法 + 路由索引（唯一入口）
    └── {group_id}/
        ├── attention.md    # P0: 当前聚焦
        ├── project.md      # P1: 项目静态信息
        ├── experience.md   # P2: 经验/决策日志
        ├── people.md       # P3: 人员画像
        └── conventions/    # L3: 细分规范
            ├── api.md
            ├── db.md
            └── frontend.md
```

**核心原则**：`{group_id}.md` 是唯一入口。Agent 必须在索引确认后才能加载子文件。禁止绕过索引直接读取子目录。

## 协议流程：五步加载法

### Step 1 — 路由定位
识别用户提及的群聊（如 `groupA`），读取其索引：
```
memory_get("memory/groups/groupA.md")
```
提取：
- `Hard Rules` — 群聊红线规则
- `路由索引` — 所有子文件的加载条件和优先级

### Step 2 — 意图匹配
分析用户当前输入，匹配路由索引表中的"触发场景"。每次只匹配**一个最匹配的文件**（优先级最高的）。

如果无法确定，允许用 `memory_search` 辅助：
```
memory_search("用户意图关键词", path_prefix="memory/groups/groupA")
```

### Step 3 — 显式加载
```
memory_get("memory/groups/groupA/{匹配文件}.md")
```
在 reasoning 中记录：
```
[LOAD] groupA/{文件} | 触发条件: {场景}
```

### Step 4 — 子层控制
仅当 Step 3 的文件明确引用 `conventions/` 下内容时，才加载对应子文件。一次只加载 **1 个**子文件。

### Step 5 — 预算熔断
群聊记忆累计加载量（估算 tokens）超过 `groupA.md` 中 `memory_budget` 时：
- 停止加载新文件
- 提示用户："群聊记忆预算已满，建议归档旧条目或缩小加载范围。"

## 关键约束

### 入口管制
- 禁止直接 `memory_get("memory/groups/{group_id}/*.md")` 或子目录文件
- 禁止使用 `memory_search` 直接搜索 `groups/{group_id}` 内部内容而不先加载索引

### 加载纪律
- 单次会话最多加载 **2 个 P0-P2 文件 + 1 个 P3 文件**
- 加载 `conventions/` 前必须确认任务涉及其领域
- 禁止一次性加载 `conventions/` 下所有文件
- 如果 `attention.md` 标记了"项目已归档"，禁止加载 `project.md` 以外的任何文件

### 跨群聊隔离
- 当前会话聚焦 `groupA` 时，禁止加载 `groupB.md` 及其子文件
- 用户明确切换话题到 `groupB` 时：
  1. 清理 `groupA` 相关上下文（标记已加载的文件为"可卸载"）
  2. 从 Step 1 重新开始加载 `groupB.md`

### 更新与回写
任务完成后，如果有新的决策或经验：
- 追加到 `memory/groups/{group_id}/experience.md`（追加-only）
- 如果改变了当前任务状态，更新 `memory/groups/{group_id}/attention.md`
- **禁止**直接修改 `group_id.md` 的索引结构（除非新增/删除了子文件）

## 反模式清单

| 反模式 | 正确做法 |
|--------|----------|
| 一次加载 groupA.md 的所有引用文件 | 每次只加载一个匹配文件 |
| 跳过索引直接读 attention.md | 必须先加载索引 |
| 同时加载两个群聊的索引 | 群聊切换时先清理再重新加载 |
| 全文加载 experience.md | 搜索命中后片段加载 |
| 索引过时未维护 | Agent 新增子文件后自动更新索引表 |

## 快速部署

详见 `references/agents-config.md` — 如何在 AGENTS.md 中配置本协议。
详见 `references/quickstart.md` — 为你的群聊快速启用渐进式披露。
