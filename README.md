# Claude Code 插件包 (cj)

一套预配置的 Claude Code 插件集合，用于快速在新电脑上复现开发环境。

## 快速安装

### Windows (PowerShell)
```powershell
.\setup.ps1
```

### Linux / macOS
```bash
bash setup.sh
```

安装脚本会自动完成：
1. 注册所有需要的插件市场
2. 安装所有插件
3. 复制自定义技能到 `~/.claude/skills/`
4. 合并 settings.json 配置

---

## 插件列表

### LSP 语言服务器 (代码智能)

| 插件名 | 市场 | 说明 |
|--------|------|------|
| **typescript-lsp** | claude-plugins-official | TypeScript/JavaScript 代码补全、类型检查、跳转定义 |
| **vtsls** | claude-code-lsps | Vue/TypeScript 语言服务器，对 .vue 文件支持更好 |
| **vscode-langservers** | claude-code-lsps | VSCode 语言服务器集合，支持 HTML/CSS/JSON/Markdown |
| **jdtls-lsp** | claude-plugins-official | Eclipse JDT Java 语言服务器，智能补全和重构 |
| **pyright-lsp** | claude-plugins-official | Pyright Python 类型检查器，快速静态分析 |
| **csharp-lsp** | claude-plugins-official | C# 语言服务器，支持 .NET 项目 |

### 工具与集成

| 插件名 | 市场 | 说明 |
|--------|------|------|
| **context7** | claude-plugins-official | 实时文档查询，自动获取最新库/框架文档 |
| **superpowers** | claude-plugins-official | 开发工作流增强合集（头脑风暴、TDD、代码审查、调试等），项目级安装 |

### Agent Skills (智能体技能)

| 插件名 | 市场 | 说明 |
|--------|------|------|
| **document-skills** | anthropic-agent-skills | 文档处理技能（PDF/Word/Excel 等） |
| **example-skills** | anthropic-agent-skills | 示例技能集（技能开发参考） |
| **claude-api** | anthropic-agent-skills | Claude API / Anthropic SDK 开发、调试和优化 |
| **frontend-design** | anthropic-agent-skills | 前端界面设计，生成生产级前端界面 |

### 自定义技能

| 技能名 | 说明 |
|--------|------|
| **self-improving-agent** | 自动捕获学习记录、错误和用户纠正，实现持续改进 |

---

## 插件详情

### 1. typescript-lsp (TypeScript 语言服务器)
- **功能**: 代码补全、类型错误检测、跳转到定义、查找引用、悬停文档
- **适用场景**: 所有 TypeScript/JavaScript 项目

### 2. vtsls (Vue TypeScript 语言服务器)
- **功能**: 专为 Vue 单文件组件(.vue)优化的 TS 服务器
- **适用场景**: Vue3 + TypeScript 项目
- **亮点**: 比标准 typescript-lsp 对 .vue 文件支持更好

### 3. vscode-langservers (VSCode 语言服务器集合)
- **功能**: HTML/CSS/JSON/Markdown 语法高亮和补全
- **适用场景**: 前端项目、配置文件编辑

### 4. jdtls-lsp (Java 语言服务器)
- **功能**: Java 代码智能补全、重构、import 整理、Maven/Gradle 项目支持
- **适用场景**: Spring Boot / Java 后端项目

### 5. pyright-lsp (Python 类型检查器)
- **功能**: 快速 Python 类型检查、代码补全、静态分析
- **适用场景**: Python 脚本、AI/ML 项目
- **亮点**: 比 Jedi 更快，对大型项目内存占用更少

### 6. csharp-lsp (C# 语言服务器)
- **功能**: C# 代码补全、错误检测、.NET 项目支持
- **适用场景**: .NET 项目、Unity 开发

### 7. context7 (实时文档查询)
- **功能**: 根据代码上下文自动获取最新库/框架文档
- **适用场景**: 使用第三方库时自动查询 API 用法
- **亮点**: 避免使用过时的训练数据，总是获取最新文档

### 8. superpowers (开发工作流增强)
- **功能**: 包含以下子技能：
  - `brainstorming` - 开发前头脑风暴
  - `test-driven-development` - TDD 测试驱动开发
  - `systematic-debugging` - 系统化调试
  - `writing-plans` - 编写实施计划
  - `executing-plans` - 执行实施计划
  - `requesting-code-review` / `receiving-code-review` - 代码审查
  - `verification-before-completion` - 完成前验证
  - `dispatching-parallel-agents` - 并行代理分发
  - `using-git-worktrees` - Git 工作树隔离
  - `finishing-a-development-branch` - 分支完成处理
  - `subagent-driven-development` - 子代理驱动开发
- **注意**: 此插件为项目级安装，需在每个项目中单独启用

### 9. document-skills (文档处理)
- **功能**: 处理各类文档文件，如 PDF、Word、Excel 等
- **适用场景**: 需要分析和生成文档的任务

### 10. example-skills (示例技能)
- **功能**: 提供技能开发示例和模板
- **适用场景**: 开发自定义技能时的参考

### 11. claude-api (Claude API 开发)
- **功能**: Claude API / Anthropic SDK 应用的构建、调试和优化
- **适用场景**: 开发使用 Claude API 的应用
- **亮点**: 自动处理 prompt caching、模型迁移等


### 12. frontend-design (前端界面设计)
- **功能**: 创建独特的、生产级前端界面，包含完整的 HTML/CSS/JS 代码
- **适用场景**: 需要快速生成高质量前端页面、Landing Page、Dashboard 等
- **亮点**: 自动输出可直接使用的完整前端代码，涵盖设计、交互和响应式布局
---

## 插件市场来源

| 市场名称 | GitHub 仓库 |
|----------|-------------|
| claude-plugins-official | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| claude-code-lsps | [Piebald-AI/claude-code-lsps](https://github.com/Piebald-AI/claude-code-lsps) |
| claude-code-plugins | [anthropics/claude-code](https://github.com/anthropics/claude-code) |
| anthropic-agent-skills | [anthropics/skills](https://github.com/anthropics/skills) |

---

## 手动安装

如果自动脚本失败，可以手动执行以下步骤：

### 1. 注册市场
在 Claude Code 中运行：
```
/plugin marketplace add anthropics/claude-plugins-official
/plugin marketplace add Piebald-AI/claude-code-lsps
/plugin marketplace add anthropics/claude-code
/plugin marketplace add https://github.com/anthropics/skills.git
```

### 2. 安装插件
```
/plugin install typescript-lsp@claude-plugins-official
/plugin install vtsls@claude-code-lsps
/plugin install vscode-langservers@claude-code-lsps
/plugin install jdtls-lsp@claude-plugins-official
/plugin install pyright-lsp@claude-plugins-official
/plugin install csharp-lsp@claude-plugins-official
/plugin install context7@claude-plugins-official
/plugin install document-skills@anthropic-agent-skills
/plugin install example-skills@anthropic-agent-skills
/plugin install claude-api@anthropic-agent-skills
/plugin install frontend-design@anthropic-agent-skills
```

### 3. 安装自定义技能
```bash
cp -r skills/self-improving-agent ~/.claude/skills/
```

### 4. 合并配置
将 `settings-template.json` 中的内容合并到 `~/.claude/settings.json`

---

## 配置说明

`settings-template.json` 是模板文件，你需要修改以下内容后合并到 `~/.claude/settings.json`：

- `env.ANTHROPIC_AUTH_TOKEN` - 替换为你的 API Key
- `env.ANTHROPIC_BASE_URL` - 如使用 DeepSeek 等第三方 API，修改此地址
- `hooks.SessionStart` - 按需修改或删除启动钩子
- `permissions.allow/deny` - 按需调整权限

**重要**: 不要直接覆盖 `~/.claude/settings.json`，只合并需要的部分。
