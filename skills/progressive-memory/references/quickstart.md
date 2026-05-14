# 快速启动指南

> 10 分钟为你现有的群聊启用渐进式披露。

## Step 1: 创建目录

```bash
cd ${WORKSPACE}

# 创建 groups 命名空间（如果还没有）
mkdir -p memory/groups/{your-group}/conventions

# 创建首层文件
touch memory/groups/{your-group}.md
touch memory/groups/{your-group}/{attention,project,experience,people}.md
```

## Step 2: 填写索引

编辑 `memory/groups/{your-group}.md`，填入：
1. 群聊硬规则（2-5 条专属红线）
2. 路由索引表（3-5 个触发场景 → 文件映射）

模板见 `memory/groups/groupA.md`。

## Step 3: 填写当前状态

编辑 `memory/groups/{your-group}/attention.md`：
1. 当前活跃任务（1-3 个）
2. 阻断项
3. 环境快照

## Step 4: 部署 Skill

```bash
# 复制 skill 到 OpenClaw skills 目录
cp -r skills/progressive-memory ~/.openclaw/skills/

# 或者只是让 AGENTS.md 包含 Group Memory Protocol（见 references/agents-config.md）
```

## Step 5: 测试

给你的 Agent 发送一条涉及群聊上下文的消息，观察它是否：
1. ✅ 先加载了 `{your-group}.md`（索引）
2. ✅ 按优先级加载了一个子文件
3. ❌ 没有直接读子目录文件
4. ❌ 没有同时加载所有 conventions/

## 推荐迭代路径

| 时间 | 任务 |
|------|------|
| 今天（10分钟） | 搭好目录和索引 |
| 今天（20分钟） | 把现有群聊知识拆入 project.md / experience.md |
| 本周 | 观察 Agent 行为，收紧 AGENTS.md 约束 |
| 日常 | 任务完成后向 experience.md 追加新决策 |
