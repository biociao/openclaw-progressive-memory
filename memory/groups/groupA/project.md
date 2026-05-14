# Project — 项目背景

> 📐 P1 优先级 — 涉及技术选型、架构讨论、新人 onboarding 时加载。

## 技术栈

- 后端: Node.js 20 + Fastify
- 数据库: PostgreSQL 16 + Drizzle ORM（新模块）/ Prisma（旧模块）
- 前端: React 19 + Vite
- 部署: Docker + GitHub Actions → AWS ECS

## 架构约束

- 所有对外 API 必须走 BFF 层，禁止前端直连微服务
- 数据库分读写副本，写操作必须带 `?_rw=true`
- 旧模块（`src/legacy/`）禁止引入新依赖

## 规范索引

- API 细节: `conventions/api.md`
- DB 细节: `conventions/db.md`
