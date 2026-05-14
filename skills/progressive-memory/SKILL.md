---
name: progressive-memory
description: "群聊渐进式记忆披露协议。当 Agent 需要在群聊/团队/项目协作场景中访问历史记忆时启用。避免 Agent 一次性加载所有记忆或跳过索引直接读子目录。不适用：单次无群聊场景的标准问答。"
---

# Progressive Memory — 渐进式披露协议

Agent 在群聊中访问记忆时必须遵守的**分层披露协议**：先读索引，再按需逐层加载。

## 核心规则

### 1. 入口管制
- 群聊记忆的唯一入口是 `memory/groups/{group_id}.md`（索引文件）
- **禁止**直接读取 `memory/groups/{group_id}/` 下的任何子文件
- 禁止绕过索引直接 `memory_search` 子目录

### 2. 五步加载流程

| 步骤 | 动作 | 产出 |
|------|------|------|
| 1. 路由定位 | `memory_get("memory/groups/{group_id}.md")` | Hard Rules + 路由索引表 |
| 2. 意图匹配 | 匹配当前消息到索引表中一个触发场景 | 确定要加载的文件 |
| 3. 显式加载 | `memory_get("memory/groups/{group_id}/{文件}.md")` | 实际记忆内容 |
| 4. 子层控制 | 仅当 Step 3 文件引用了 `conventions/` 时才加载 | 1 个子文件 |
| 5. 预算熔断 | 累计超过 `memory_budget` 时停止，提示用户 | 预算保护 |

每次只匹配**一个**最匹配的文件（优先级最高）。

### 3. 加载纪律
- 单会话最多 **2 个 P0-P2 文件 + 1 个 P3 文件**
- `conventions/` 一次只加载 **1 个**
- `attention.md` 标记「已归档」时，只加载 `project.md`
- 切换群聊时先清理旧上下文，再重新走 Step 1

### 4. 更新回写
- 新决策 → 追加 `experience.md`
- 任务状态变化 → 更新 `attention.md`
- 索引文件只增不删（删除时标记 `[DEPRECATED]`）

## 反模式速查

一次加载索引所有引用文件 ❌ → 每次只加载一个 ✅
跳过索引直接读子文件 ❌ → 先加载索引 ✅
同时加载两个群聊 ❌ → 切换时清理再重载 ✅
全文加载 experience.md ❌ → 搜索命中后片段加载 ✅

## 部署

- `references/agents-config.md` — 协议追加到 AGENTS.md
- `references/quickstart.md` — 10 分钟为群聊启用