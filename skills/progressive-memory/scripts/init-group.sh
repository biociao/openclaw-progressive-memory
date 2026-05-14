#!/usr/bin/env bash
# init-group.sh — 为渐进式披露记忆协议初始化一个新群聊目录
# 用法: ./init-group.sh <group_id>
# 示例: ./init-group.sh clawroom

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "用法: $0 <group_id>"
  echo "示例: $0 clawroom"
  exit 1
fi

GROUP_ID="$1"
BASE_DIR="memory/groups"

# 创建目录结构
mkdir -p "${BASE_DIR}/${GROUP_ID}/conventions"

# 复制种子文件
for file in attention project experience people; do
  if [ -f "${BASE_DIR}/groupA/${file}.md" ]; then
    cp "${BASE_DIR}/groupA/${file}.md" "${BASE_DIR}/${GROUP_ID}/${file}.md"
    echo "  ✓ ${file}.md"
  else
    touch "${BASE_DIR}/${GROUP_ID}/${file}.md"
    echo "  ✓ ${file}.md (空文件)"
  fi
done

# 创建索引文件（从 groupA.md 模板）
if [ -f "${BASE_DIR}/groupA.md" ]; then
  cp "${BASE_DIR}/groupA.md" "${BASE_DIR}/${GROUP_ID}.md"
  # 替换占位符
  sed -i '' "s/group_id: groupA/group_id: ${GROUP_ID}/" "${BASE_DIR}/${GROUP_ID}.md"
  sed -i '' "s/last_updated: [0-9-]*/last_updated: $(date +%Y-%m-%d)/" "${BASE_DIR}/${GROUP_ID}.md"
  echo "  ✓ ${GROUP_ID}.md (从模板创建)"
else
  echo "  ⚠️ 未找到 groupA.md 模板，跳过索引文件创建"
fi

echo ""
echo "✅ 群聊 '${GROUP_ID}' 初始化完成"
echo "   ${BASE_DIR}/${GROUP_ID}.md"
echo "   ${BASE_DIR}/${GROUP_ID}/{attention,project,experience,people}.md"
echo "   ${BASE_DIR}/${GROUP_ID}/conventions/"
echo ""
echo "下一步：编辑 ${BASE_DIR}/${GROUP_ID}.md 填写路由索引和硬规则"
