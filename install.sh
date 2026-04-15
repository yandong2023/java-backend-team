#!/bin/bash

# Java 后端团队技能包安装脚本
# 使用方法: ./install.sh /path/to/your/java/project

set -e

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 检查参数
if [ -z "$1" ]; then
    echo -e "${RED}错误: 请指定目标项目路径${NC}"
    echo "使用方法: ./install.sh /path/to/your/java/project"
    exit 1
fi

TARGET_DIR="$1"

# 检查目标目录是否存在
if [ ! -d "$TARGET_DIR" ]; then
    echo -e "${RED}错误: 目标目录不存在: $TARGET_DIR${NC}"
    exit 1
fi

echo -e "${GREEN}=== Java 后端团队技能包安装 ===${NC}\n"
echo "目标目录: $TARGET_DIR"
echo ""

# 获取当前脚本所在目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 复制 AGENTS.md
echo -e "${YELLOW}[1/3]${NC} 复制 AGENTS.md..."
if [ -f "$TARGET_DIR/AGENTS.md" ]; then
    echo -e "${YELLOW}警告: AGENTS.md 已存在，创建备份...${NC}"
    cp "$TARGET_DIR/AGENTS.md" "$TARGET_DIR/AGENTS.md.backup.$(date +%Y%m%d_%H%M%S)"
fi
cp "$SCRIPT_DIR/AGENTS.md" "$TARGET_DIR/AGENTS.md"
echo -e "${GREEN}✓${NC} AGENTS.md 复制完成"

# 复制 .codex 目录
echo -e "\n${YELLOW}[2/3]${NC} 复制 .codex 目录..."
if [ -d "$TARGET_DIR/.codex/skills/java-backend-team" ]; then
    echo -e "${YELLOW}警告: .codex/skills/java-backend-team 已存在，创建备份...${NC}"
    mv "$TARGET_DIR/.codex/skills/java-backend-team" "$TARGET_DIR/.codex/skills/java-backend-team.backup.$(date +%Y%m%d_%H%M%S)"
fi
mkdir -p "$TARGET_DIR/.codex/skills"
cp -r "$SCRIPT_DIR/.codex/skills/java-backend-team" "$TARGET_DIR/.codex/skills/"
echo -e "${GREEN}✓${NC} .codex 目录复制完成"

# 复制使用示例（可选）
echo -e "\n${YELLOW}[3/3]${NC} 复制使用示例文档（可选）..."
read -p "是否复制 USAGE_EXAMPLES.md 到目标项目？(y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    cp "$SCRIPT_DIR/USAGE_EXAMPLES.md" "$TARGET_DIR/USAGE_EXAMPLES.md"
    echo -e "${GREEN}✓${NC} USAGE_EXAMPLES.md 复制完成"
else
    echo -e "${YELLOW}跳过${NC} USAGE_EXAMPLES.md"
fi

# 完成
echo -e "\n${GREEN}=== 安装完成！===${NC}\n"
echo "已安装的文件："
echo "  - $TARGET_DIR/AGENTS.md"
echo "  - $TARGET_DIR/.codex/skills/java-backend-team/SKILL.md"
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "  - $TARGET_DIR/USAGE_EXAMPLES.md"
fi

echo -e "\n${GREEN}使用方法：${NC}"
echo "在 AI 对话框中输入："
echo -e "${YELLOW}请阅读 AGENTS.md 并使用 java-backend-team skill 来帮我开发${NC}"

echo -e "\n${GREEN}更多示例请查看：${NC}"
echo "  - README.md"
echo "  - USAGE_EXAMPLES.md"

echo -e "\n${GREEN}祝你使用愉快！🚀${NC}\n"
