#!/bin/bash
# Claude Code 插件包 - Linux/macOS 安装脚本
# 用法: bash setup.sh

set -e

echo "========================================"
echo " Claude Code 插件包 安装脚本 (Linux/macOS)"
echo "========================================"
echo ""

CLAUDE_DIR="$HOME/.claude"
SKILLS_DIR="$CLAUDE_DIR/skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ============================================
# 步骤 1: 检查 Claude Code 是否已安装
# ============================================
echo "[1/5] 检查 Claude Code..."
if ! command -v claude &> /dev/null; then
    echo "错误: 未找到 claude 命令。请先安装 Claude Code。"
    echo "安装指南: https://docs.anthropic.com/en/docs/claude-code"
    exit 1
fi
echo "  Claude Code 已安装"

# ============================================
# 步骤 2: 注册插件市场
# ============================================
echo "[2/5] 注册插件市场..."

for mp in \
    "anthropics/claude-plugins-official" \
    "Piebald-AI/claude-code-lsps" \
    "anthropics/claude-code"; do
    echo "  注册: $mp"
    claude plugin marketplace add "$mp" 2>/dev/null || true
done

echo "  注册: anthropic-agent-skills"
claude plugin marketplace add "https://github.com/anthropics/skills.git" 2>/dev/null || true
echo "  完成"

# ============================================
# 步骤 3: 安装插件
# ============================================
echo "[3/5] 安装插件..."

for plugin in \
    "typescript-lsp@claude-plugins-official" \
    "vtsls@claude-code-lsps" \
    "vscode-langservers@claude-code-lsps" \
    "jdtls-lsp@claude-plugins-official" \
    "pyright-lsp@claude-plugins-official" \
    "csharp-lsp@claude-plugins-official" \
    "context7@claude-plugins-official" \
    "document-skills@anthropic-agent-skills" \
    "example-skills@anthropic-agent-skills" \
    "claude-api@anthropic-agent-skills" \n    "frontend-design@anthropic-agent-skills"; do
    echo "  安装: $plugin"
    claude plugin install "$plugin" 2>/dev/null || echo "  警告: $plugin 安装可能失败，跳过..."
done
echo "  完成"

# ============================================
# 步骤 4: 安装自定义技能
# ============================================
echo "[4/5] 安装自定义技能..."

SKILL_SOURCE="$SCRIPT_DIR/skills/self-improving-agent"
SKILL_DEST="$SKILLS_DIR/self-improving-agent"

if [ -d "$SKILL_SOURCE" ]; then
    if [ -d "$SKILL_DEST" ]; then
        echo "  技能已存在，覆盖中..."
        rm -rf "$SKILL_DEST"
    fi
    mkdir -p "$SKILLS_DIR"
    cp -r "$SKILL_SOURCE" "$SKILL_DEST"
    echo "  self-improving-agent 已安装"
else
    echo "  警告: 未找到技能源目录"
fi

# ============================================
# 步骤 5: 合并 settings.json
# ============================================
echo "[5/5] 合并配置文件..."

SETTINGS_FILE="$CLAUDE_DIR/settings.json"
TEMPLATE_FILE="$SCRIPT_DIR/settings-template.json"

if [ -f "$TEMPLATE_FILE" ]; then
    if [ -f "$SETTINGS_FILE" ]; then
        echo "  settings.json 已存在，请手动合并以下文件:"
        echo "  模板: $TEMPLATE_FILE"
        echo "  目标: $SETTINGS_FILE"
        echo ""
        echo "  重要: 请修改模板中的 ANTHROPIC_AUTH_TOKEN 为你的实际 API Key"
    else
        cp "$TEMPLATE_FILE" "$SETTINGS_FILE"
        echo "  已从模板创建 settings.json"
        echo "  请编辑 $SETTINGS_FILE 并设置你的 API Key"
    fi
else
    echo "  警告: 未找到 settings-template.json"
fi

echo ""
echo "========================================"
echo " 安装完成!"
echo "========================================"
echo ""
echo "后续步骤:"
echo " 1. 编辑 ~/.claude/settings.json 设置你的 API Key"
echo " 2. 如需 superpowers 插件，在项目目录执行:"
echo "    claude plugin install superpowers@claude-plugins-official"
echo " 3. 重启 Claude Code 使配置生效"
