# AGENTS.md 配置指南

将以下内容追加到你的 `AGENTS.md` 中，确保 Agent 在启动时加载渐进式披露协议。

## 协议片段（追加到 `AGENTS.md` 末尾）

```markdown
## Group Memory Protocol（群聊记忆渐进式披露协议）

### 1. 入口管制
- 所有与群聊相关的记忆，**唯一合法入口**是 `memory/groups/{group_id}.md`
- **禁止**直接 `memory_get` 或 `memory_search` 任何 `memory/groups/{group_id}/*.md`
- 必须先加载索引文件，匹配路由表后，才能加载子文件

### 2. 渐进加载流程（必须按序执行）
Step 1 — 路由定位: memory_get("memory/groups/{group_id}.md")
Step 2 — 意图匹配: 匹配路由表中的"触发场景"
Step 3 — 显式加载: memory_get("memory/groups/{group_id}/{文件}.md")
Step 4 — 子层控制: 仅当 Step 3 引用 conventions/ 时才加载子文件
Step 5 — 预算熔断: 累计超过 memory_budget 时停止加载

### 3. 跨群聊隔离
- 当前群聊加载时禁止加载其他群聊的索引或子文件
- 切换群聊时先清理上下文，再重新加载

### 4. 更新与回写
- 新决策追加到 experience.md（追加-only）
- 任务状态变化时更新 attention.md
- 禁止直接修改 group_id.md 的索引
```

## 集成检查清单

- [ ] 协议已追加到 AGENTS.md
- [ ] `memory/groups/` 目录已存在
- [ ] 至少有一个群聊的索引文件 (`.md`) 和子目录已创建
- [ ] 群聊索引文件中包含 Hard Rules 和路由索引表
