# Progressive Memory — 渐进式披露记忆工程

> 让 AI 在群聊中不再胡吃海塞记忆，而是按需、逐层、受控地加载上下文。

## 问题

默认情况下，Agent 要么在 context 里塞进所有记忆（烧 token、注意力稀释），要么完全不记得之前发生了什么。

渐进式披露（Progressive Disclosure）通过**微型文件系统路由层**解决这个问题：每个群聊拥有一份索引文件，Agent 必须先读索引 → 理解"路在哪儿" → 再按需只加载当前任务真正需要的文件。

## 架构

```
memory/
└── groups/
    ├── groupA.md          # L0: 群聊宪法 + 路由索引（唯一入口）
    └── groupA/            # 群聊私有记忆（禁止直接加载）
        ├── attention.md   # P0: 当前聚焦（活跃任务、阻断项、环境）
        ├── project.md     # P1: 项目静态信息（技术栈、架构）
        ├── experience.md  # P2: 经验/决策日志（追加式）
        ├── people.md      # P3: 人员画像（极少加载）
        └── conventions/   # L3: 细分规范（延迟加载）
            ├── api.md
            ├── db.md
            └── frontend.md
```

## 快速开始

```bash
# 克隆模板
git clone <repo-url> your-project
cd your-project

# 重命名群聊
mv memory/groups/groupA.md memory/groups/your-group.md
mv memory/groups/groupA memory/groups/your-group

# 编辑索引，填写你的群聊规则
vim memory/groups/your-group.md

# 编辑 attention.md，填上当前活跃任务
vim memory/groups/your-group/attention.md

# 部署 skill（让 Agent 学会遵守协议）
cp -r skills/progressive-memory ~/.openclaw/skills/
```

## 三层路由架构

| 层级 | 文件 | 职责 | 加载策略 |
|------|------|------|----------|
| L0 | `groupA.md` | 入口+阀门，只放规则和地图 | 常驻/首层加载 |
| L1 | `groupA/*.md` | 核心记忆，分主题存储 | 按意图逐层加载 |
| L2 | `groupA/conventions/*.md` | 深层规范，细分领域 | 延迟加载，一次一个 |

## 四个核心文件

| 文件 | 优先级 | 内容 | 加载时机 |
|------|--------|------|----------|
| `attention.md` | P0 | 活跃任务、阻断项、环境快照 | 任何与当前工作相关的对话 |
| `project.md` | P1 | 技术栈、架构约束、规范索引 | 技术选型、架构讨论、新人 onbarding |
| `experience.md` | P2 | 历史决策、踩坑记录、复盘 | memory_search 命中后追加加载 |
| `people.md` | P3 | 人员角色、审批流程、联系方式 | 需要找人的时候 |

## 配套 Skill

详见 `skills/progressive-memory/` — 这是一个 OpenClaw 标准 skill，Agent 加载后会自动执行渐进式披露协议。

## License

MIT
