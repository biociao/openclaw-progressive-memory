# 数据库规范

> L2 子层 — 仅当任务涉及数据库操作时按需加载。

## 连接配置

- 主库: `postgresql://user:pass@host:5432/db`
- 只读副本: `postgresql://user:pass@host-ro:5432/db`

## 迁移规范

- 工具: Drizzle Kit for new modules
- 命名: `YYYYMMDD_short_description.sql`
- 回滚: 必须提供 `down` 迁移

## 命名约定

- 表名: `snake_case` 复数
- 列名: `snake_case`
- 索引: `idx_{table}_{column}`
