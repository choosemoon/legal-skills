#!/bin/bash

# 谐智法笔 · 法学名家视角 一键安装脚本
# Legal Skills One-click Installation Script

set -e

echo "============================================"
echo "  谐智法笔 · 法学名家视角 安装脚本"
echo "  Legal Skills Installation Script"
echo "============================================"
echo ""

# 检查是否在正确的目录
if [ ! -f "README.md" ]; then
    echo "❌ 请在项目根目录运行此脚本"
    exit 1
fi

# 创建目标目录
SKILLS_DIR="$HOME/.claude/skills"
echo "📁 创建目录: $SKILLS_DIR"
mkdir -p "$SKILLS_DIR"

# 安装各个视角
PERSPECTIVES=("zhangmingkai-perspective" "wangliming-perspective" "gaomingxuan-perspective" "zhangxinbao-perspective")

for perspective in "${PERSPECTIVES[@]}"; do
    if [ -d "$perspective" ]; then
        echo ""
        echo "🔧 安装 $perspective..."
        if [ -f "$perspective/install.sh" ]; then
            cd "$perspective"
            chmod +x install.sh
            ./install.sh
            cd - > /dev/null
        else
            # 如果没有单独的安装脚本，直接复制
            echo "📋 直接复制 $perspective 到 $SKILLS_DIR..."
            cp -r "$perspective" "$SKILLS_DIR/"
        fi
        echo "✅ $perspective 安装完成"
    else
        echo "⚠️ 跳过 $perspective (目录不存在)"
    fi
done

echo ""
echo "============================================"
echo "🎉 安装成功！"
echo "============================================"
echo ""
echo "📖 使用说明："
echo "1. 打开 Claude Code"
echo "2. 使用 @ 符号即可调用各个视角"
echo ""
echo "📚 已安装的视角："
for perspective in "${PERSPECTIVES[@]}"; do
    if [ -d "$SKILLS_DIR/$perspective" ]; then
        case "$perspective" in
            "zhangmingkai-perspective")
                echo "   - @张明楷视角"
                ;;
            "wangliming-perspective")
                echo "   - @王利明视角"
                ;;
            "gaomingxuan-perspective")
                echo "   - @高铭暄视角"
                ;;
            "zhangxinbao-perspective")
                echo "   - @张新宝视角"
                ;;
        esac
    fi
done
echo ""
echo "💡 提示：你也可以单独进入每个视角目录运行 install.sh"
echo "--------------------------------------------"