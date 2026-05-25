# Claude Code 插件包 - Windows 安装脚本
# 用法: .\setup.ps1

$ErrorActionPreference = "Stop"
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Claude Code 插件包 安装脚本 (Windows)" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$ClaudeDir = "$env:USERPROFILE\.claude"
$SkillsDir = "$ClaudeDir\skills"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# ============================================
# 步骤 1: 检查 Claude Code 是否已安装
# ============================================
Write-Host "[1/5] 检查 Claude Code..." -ForegroundColor Yellow
$claude = Get-Command claude -ErrorAction SilentlyContinue
if (-not $claude) {
    Write-Host "错误: 未找到 claude 命令。请先安装 Claude Code。" -ForegroundColor Red
    Write-Host "安装指南: https://docs.anthropic.com/en/docs/claude-code" -ForegroundColor Red
    exit 1
}
Write-Host "  Claude Code 已安装" -ForegroundColor Green

# ============================================
# 步骤 2: 注册插件市场
# ============================================
Write-Host "[2/5] 注册插件市场..." -ForegroundColor Yellow

$marketplaces = @(
    "anthropics/claude-plugins-official",
    "Piebald-AI/claude-code-lsps",
    "anthropics/claude-code"
)

foreach ($mp in $marketplaces) {
    Write-Host "  注册: $mp"
    claude plugin marketplace add $mp 2>&1 | Out-Null
}

Write-Host "  注册: anthropic-agent-skills"
claude plugin marketplace add https://github.com/anthropics/skills.git 2>&1 | Out-Null
Write-Host "  完成" -ForegroundColor Green

# ============================================
# 步骤 3: 安装插件
# ============================================
Write-Host "[3/5] 安装插件..." -ForegroundColor Yellow

$plugins = @(
    "typescript-lsp@claude-plugins-official",
    "vtsls@claude-code-lsps",
    "vscode-langservers@claude-code-lsps",
    "jdtls-lsp@claude-plugins-official",
    "pyright-lsp@claude-plugins-official",
    "csharp-lsp@claude-plugins-official",
    "context7@claude-plugins-official",
    "document-skills@anthropic-agent-skills",
    "example-skills@anthropic-agent-skills",
    "claude-api@anthropic-agent-skills",
    "frontend-design@anthropic-agent-skills"
)

foreach ($plugin in $plugins) {
    Write-Host "  安装: $plugin"
    claude plugin install $plugin 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  警告: $plugin 安装可能失败，跳过..." -ForegroundColor Yellow
    }
}
Write-Host "  完成" -ForegroundColor Green

# ============================================
# 步骤 4: 安装自定义技能
# ============================================
Write-Host "[4/5] 安装自定义技能..." -ForegroundColor Yellow

$SkillSource = Join-Path $ScriptDir "skills\self-improving-agent"
$SkillDest = Join-Path $SkillsDir "self-improving-agent"

if (Test-Path $SkillSource) {
    if (Test-Path $SkillDest) {
        Write-Host "  技能已存在，覆盖中..."
        Remove-Item -Recurse -Force $SkillDest
    }
    Copy-Item -Recurse $SkillSource $SkillDest
    Write-Host "  self-improving-agent 已安装" -ForegroundColor Green
} else {
    Write-Host "  警告: 未找到技能源目录" -ForegroundColor Yellow
}

# ============================================
# 步骤 5: 合并 settings.json
# ============================================
Write-Host "[5/5] 合并配置文件..." -ForegroundColor Yellow

$SettingsFile = Join-Path $ClaudeDir "settings.json"
$TemplateFile = Join-Path $ScriptDir "settings-template.json"

if (Test-Path $TemplateFile) {
    if (Test-Path $SettingsFile) {
        Write-Host "  settings.json 已存在，请手动合并以下文件:"
        Write-Host "  模板: $TemplateFile" -ForegroundColor Cyan
        Write-Host "  目标: $SettingsFile" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "  重要: 请修改模板中的 ANTHROPIC_AUTH_TOKEN 为你的实际 API Key" -ForegroundColor Yellow
    } else {
        Copy-Item $TemplateFile $SettingsFile
        Write-Host "  已从模板创建 settings.json" -ForegroundColor Green
        Write-Host "  请编辑 $SettingsFile 并设置你的 API Key" -ForegroundColor Yellow
    }
} else {
    Write-Host "  警告: 未找到 settings-template.json" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " 安装完成!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "后续步骤:" -ForegroundColor White
Write-Host " 1. 编辑 ~/.claude/settings.json 设置你的 API Key"
Write-Host " 2. 如需 superpowers 插件，在项目目录执行:"
Write-Host "    claude plugin install superpowers@claude-plugins-official"
Write-Host " 3. 重启 Claude Code 使配置生效"
