---
group_id: groupA
last_updated: 2026-05-14
status: active
memory_budget: 6000
---

# Group A — 渐进式披露索引

> ⚠️ 本文件是访问此群聊记忆的**唯一合法入口**。
> Agent **禁止直接** `memory_get` 或 `memory_search` 本目录下的子文件，
> 必须先加载本索引，按路由表确认后，再加载目标文件。

## Hard Rules（群聊专属红线）

_请根据你的群聊替换以下示例规则：_

- 所有 API 变更必须向后兼容 → enforcement: `project.md#兼容性`
- 禁止在群聊中讨论生产环境密钥 → enforcement: 自动拦截含 secret/key/password 的消息
- 数据库 DDL 变更必须经 DBA 审批 → enforcement: `people.md#DBA`

## 路由索引

| 触发场景 | 加载文件 | 内容摘要 | 优先级 |
|---------|---------|---------|--------|
| 当前任务、Sprint、阻断项 | `attention.md` | 活跃任务与环境状态 | P0（最先加载）|
| 技术栈、架构约束、规范 | `project.md` | 项目背景与技术决策 | P1 |
| 历史决策、踩坑记录、复盘 | `experience.md` | 追加式经验日志 | P2 |
| 人员分工、审批流程、联系方式 | `people.md` | 团队角色与协作规则 | P3（极少加载）|
| API 开发细节 | `conventions/api.md` | 接口规范 | P2（子层）|
| 数据库相关 | `conventions/db.md` | Schema 与迁移规范 | P2（子层）|

## 加载纪律

- 单次会话中，**最多加载 2 个 P0-P2 文件 + 1 个 P3 文件**
- 加载 `conventions/` 下文件前，必须先确认任务涉及该领域
- 禁止一次性加载 `conventions/` 下所有文件
- 如 `attention.md` 中标记了"项目已归档"，禁止加载 `project.md` 以外的文件

## 索引维护

- 新增 `groupA/` 下文件时，必须同步更新本路由索引表
- 文件删除时，标记为 `[DEPRECATED]` 而非直接删除行
