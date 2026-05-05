#!/bin/bash

# 王利明视角 Skill 安装脚本
# 适用于 OpenClaw / Trae 平台

echo "=============================================="
echo "    王利明视角 - 民法学与人格权法分析工具"
echo "=============================================="

# 检查是否为 root 用户
if [ "$(id -u)" == "0" ]; then
    echo "警告：不建议以 root 用户身份安装"
fi

# 设置安装目录
SKILL_NAME="wangliming-perspective"
SKILL_DIR="$HOME/.openclaw/skills/$SKILL_NAME"

echo "安装目录: $SKILL_DIR"

# 创建技能目录
mkdir -p "$SKILL_DIR"

# 复制技能文件
cp SKILL.md "$SKILL_DIR/"

echo ""
echo "技能文件已复制到: $SKILL_DIR"

# 检查 OpenClaw 配置
if [ -f "$HOME/.openclaw/config.yaml" ]; then
    echo ""
    echo "检测到 OpenClaw 配置文件"
    
    # 检查技能是否已注册
    if grep -q "$SKILL_NAME" "$HOME/.openclaw/config.yaml"; then
        echo "技能已注册，无需重复注册"
    else
        echo "正在注册技能..."
        echo "- name: $SKILL_NAME" >> "$HOME/.openclaw/config.yaml"
        echo "  path: $SKILL_DIR/SKILL.md" >> "$HOME/.openclaw/config.yaml"
        echo "  enabled: true" >> "$HOME/.openclaw/config.yaml"
        echo "技能注册成功"
    fi
else
    echo ""
    echo "未检测到 OpenClaw 配置文件"
    echo "请手动将以下内容添加到您的 OpenClaw 配置中:"
    echo ""
    echo "- name: $SKILL_NAME"
    echo "  path: $SKILL_DIR/SKILL.md"
    echo "  enabled: true"
fi

echo ""
echo "=============================================="
echo "         安装完成！"
echo "=============================================="
echo ""
echo "使用方式:"
echo "1. 重启 OpenClaw"
echo "2. 输入包含以下关键词自动触发:"
echo "   - 人格权、合同效力、物权变动"
echo "   - 王利明、民法典、人格权保护"
echo ""
echo "手动调用:"
echo "  分析这个合同效力问题：[问题描述]"
echo ""
echo "文件分析:"
echo "  上传 PDF/MD/TXT 文件自动分析"
echo ""
echo "=============================================="