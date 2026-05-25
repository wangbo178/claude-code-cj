---
name: self-improvement
description: "捕获学习、错误和更正以实现持续改进。使用场景：(1) 命令或操作意外失败，(2) 用户纠正Claude（'不对...', '实际上...'），(3) 用户请求不存在的功能，(4) 外部API或工具失败，(5) Claude发现知识已过时或不正确，(6) 为重复任务发现更好的方法。还应在主要任务前审阅学习记录。"
metadata:
---

# 自我改进技能

将学习内容和错误记录到markdown文件中，以实现持续改进。编码代理可以稍后处理这些内容以进行修复，重要的学习记录会被提升到项目内存中。

## 快速参考

| 情况 | 操作 |
|------|------|
| 命令/操作失败 | 记录到 `.learnings/ERRORS.md` |
| 用户纠正你 | 记录到 `.learnings/LEARNINGS.md`，类别为 `correction` |
| 用户需要缺失功能 | 记录到 `.learnings/FEATURE_REQUESTS.md` |
| API/外部工具失败 | 记录到 `.learnings/ERRORS.md`，包含集成详情 |
| 知识已过时 | 记录到 `.learnings/LEARNINGS.md`，类别为 `knowledge_gap` |
| 发现更好方法 | 记录到 `.learnings/LEARNINGS.md`，类别为 `best_practice` |
| 简化/加强重复模式 | 更新 `.learnings/LEARNINGS.md`，包含 `Source: simplify-and-harden` 和稳定的 `Pattern-Key` |
| 类似现有条目 | 用 `**另见**` 链接，考虑提升优先级 |
| 广泛适用的学习 | 提升到 `CLAUDE.md`、`AGENTS.md` 和/或 `.github/copilot-instructions.md` |
| 工作流改进 | 提升到 `AGENTS.md`（OpenClaw 工作区） |
| 工具注意事项 | 提升到 `TOOLS.md`（OpenClaw 工作区） |
| 行为模式 | 提升到 `SOUL.md`（OpenClaw 工作区） |

## OpenClaw 设置（推荐）

OpenClaw 是该技能的主要平台。它使用基于工作区的提示注入，自动加载技能。

### 安装

**通过 ClawdHub（推荐）：**
```bash
clawdhub install self-improving-agent
```

**手动：**
```bash
git clone https://github.com/peterskoett/self-improving-agent.git ~/.openclaw/skills/self-improving-agent
```

原始仓库改编自：https://github.com/pskoett/pskoett-ai-skills - https://github.com/pskoett/pskoett-ai-skills/tree/main/skills/self-improvement

### 工作区结构

OpenClaw 在每个会话中注入这些文件：

```
~/.openclaw/workspace/
├── AGENTS.md          # 多代理工作流，委派模式
├── SOUL.md            # 行为准则，个性，原则
├── TOOLS.md           # 工具能力，集成注意事项
├── MEMORY.md          # 长期内存（仅主会话）
├── memory/            # 日常内存文件
│   └── YYYY-MM-DD.md
└── .learnings/        # 本技能的日志文件
    ├── LEARNINGS.md
    ├── ERRORS.md
    └── FEATURE_REQUESTS.md
```

### 创建学习文件

在 Windows 上运行（使用 PowerShell）：
```powershell
New-Item -ItemType Directory -Path $env:USERPROFILE\.openclaw\workspace\.learnings -Force
```

或者在 Git Bash 中：
```bash
mkdir -p ~/.openclaw/workspace/.learnings
```

然后创建日志文件（或从 `assets/` 复制）：
- `LEARNINGS.md` — 纠正、知识缺口、最佳实践
- `ERRORS.md` — 命令失败、异常
- `FEATURE_REQUESTS.md` — 用户请求的功能

### 提升目标

当学习被证明广泛适用时，将其提升到工作区文件：

| 学习类型 | 提升至 | 示例 |
|---------|--------|------|
| 行为模式 | `SOUL.md` | "言简意赅，避免声明" |
| 工作流改进 | `AGENTS.md` | "为长时间任务生成子代理" |
| 工具注意事项 | `TOOLS.md` | "Git push 需要先配置认证" |

### 会话间通信

OpenClaw 提供跨会话共享学习的工具：

- **sessions_list** — 查看活跃/最近的会话
- **sessions_history** — 阅读其他会话的记录
- **sessions_send** — 将学习发送到其他会话
- **sessions_spawn** — 为后台工作生成子代理

### 可选：启用钩子

对于会话开始时的自动提醒：

在 Windows 上（PowerShell）：
```powershell
Copy-Item -Recurse -Path "hooks/openclaw" -Destination "$env:USERPROFILE\.openclaw\hooks\self-improvement"
```

或者在 Git Bash 中：
```bash
cp -r hooks/openclaw ~/.openclaw/hooks/self-improvement
```

然后启用它：
```bash
openclaw hooks enable self-improvement
```

详见 `references/openclaw-integration.md`。

---

## 通用设置（其他代理）

对于 Claude Code、Codex、Copilot 或其他代理，在你的项目中创建 `.learnings/`：

在 Windows 上（PowerShell）：
```powershell
New-Item -ItemType Directory -Path ".learnings" -Force
```

或者在 Git Bash 中：
```bash
mkdir -p .learnings
```

从 `assets/` 复制模板或创建带标题的文件。

### 添加对代理文件的参考

将参考添加到 `AGENTS.md`、`CLAUDE.md` 或 `.github/copilot-instructions.md`，以提醒自己记录学习内容。（这是基于钩子的提醒的替代方案）

#### 自我改进工作流

当发生错误或更正时：
1. 记录到 `.learnings/ERRORS.md`、`LEARNINGS.md` 或 `FEATURE_REQUESTS.md`
2. 审阅并将广泛适用的学习提升到：
   - `CLAUDE.md` - 项目事实和惯例
   - `AGENTS.md` - 工作流和自动化
   - `.github/copilot-instructions.md` - Copilot 上下文

## 日志格式

### 学习条目

追加到 `.learnings/LEARNINGS.md`：

```markdown
## [LRN-YYYYMMDD-XXX] 类别

**记录时间**：ISO-8601 时间戳
**优先级**：low | medium | high | critical
**状态**：pending
**区域**：frontend | backend | infra | tests | docs | config

### 总结
学到内容的单行描述

### 详情
完整背景：发生了什么、什么地方出错、正确做法是什么

### 建议操作
进行的具体修复或改进

### 元数据
- 来源：conversation | error | user_feedback
- 相关文件：path/to/file.ext
- 标签：tag1, tag2
- 另见：LRN-20250110-001（如果与现有条目相关）
- 模式键：simplify.dead_code | harden.input_validation（可选，用于重复模式跟踪）
- 重复计数：1（可选）
- 首次发现：2025-01-15（可选）
- 最后发现：2025-01-15（可选）

---
```

### 错误条目

追加到 `.learnings/ERRORS.md`：

```markdown
## [ERR-YYYYMMDD-XXX] 技能或命令名称

**记录时间**：ISO-8601 时间戳
**优先级**：high
**状态**：pending
**区域**：frontend | backend | infra | tests | docs | config

### 总结
失败内容的简要描述

### 错误
```
实际错误消息或输出
```

### 背景
- 尝试的命令/操作
- 使用的输入或参数
- 相关环境详情

### 建议修复
如果可识别，什么可能解决这个问题

### 元数据
- 可重现：yes | no | unknown
- 相关文件：path/to/file.ext
- 另见：ERR-20250110-001（如果重复）

---
```

### 功能请求条目

追加到 `.learnings/FEATURE_REQUESTS.md`：

```markdown
## [FEAT-YYYYMMDD-XXX] 功能名称

**记录时间**：ISO-8601 时间戳
**优先级**：medium
**状态**：pending
**区域**：frontend | backend | infra | tests | docs | config

### 请求的功能
用户想要做什么

### 用户背景
他们为什么需要它，他们在解决什么问题

### 复杂度估计
simple | medium | complex

### 建议实现
这如何可以被构建，它可能扩展什么

### 元数据
- 频率：first_time | recurring
- 相关功能：existing_feature_name

---
```

## ID 生成

格式：`TYPE-YYYYMMDD-XXX`
- TYPE：`LRN`（学习）、`ERR`（错误）、`FEAT`（功能）
- YYYYMMDD：当前日期
- XXX：顺序号或随机 3 个字符（例如 `001`、`A7B`）

示例：`LRN-20250115-001`、`ERR-20250115-A3F`、`FEAT-20250115-002`

## 解决条目

当问题被修复时，更新条目：

1. 更改 `**状态**：pending` → `**状态**：resolved`
2. 在元数据后添加解决块：

```markdown
### 解决
- **解决时间**：2025-01-16T09:00:00Z
- **提交/PR**：abc123 或 #42
- **备注**：简要描述做了什么
```

其他状态值：
- `in_progress` - 正在积极处理
- `wont_fix` - 决定不处理（在解决备注中添加原因）
- `promoted` - 提升到 CLAUDE.md、AGENTS.md 或 .github/copilot-instructions.md

## 推广到项目内存

当学习广泛适用时（不是一次性修复），将其推广到永久项目内存。

### 何时推广

- 学习适用于多个文件/功能
- 任何贡献者（人类或AI）应该知道的知识
- 防止重复犯错
- 记录项目特定的惯例

### 推广目标

| 目标 | 属于内容 |
|------|---------|
| `CLAUDE.md` | 项目事实、惯例、所有Claude交互的注意事项 |
| `AGENTS.md` | 代理特定的工作流、工具使用模式、自动化规则 |
| `.github/copilot-instructions.md` | 项目上下文和GitHub Copilot惯例 |
| `SOUL.md` | 行为准则、沟通风格、原则（OpenClaw工作区） |
| `TOOLS.md` | 工具能力、使用模式、集成注意事项（OpenClaw工作区） |

### 如何推广

1. **蒸馏**学习成简洁规则或事实
2. **添加**到目标文件中的适当部分（如果需要则创建文件）
3. **更新**原始条目：
   - 更改 `**状态**：pending` → `**状态**：promoted`
   - 添加 `**推广到**：CLAUDE.md`、`AGENTS.md` 或 `.github/copilot-instructions.md`

### 推广示例

**学习**（详细）：
> 项目使用 pnpm 工作区。尝试了 `npm install` 但失败。
> 锁定文件是 `pnpm-lock.yaml`。必须使用 `pnpm install`。

**在 CLAUDE.md 中**（简洁）：
```markdown
## 构建和依赖
- 包管理器：pnpm（不是 npm）- 使用 `pnpm install`
```

**学习**（详细）：
> 修改API端点时，必须重新生成TypeScript客户端。
> 忘记这一点会在运行时导致类型不匹配。

**在 AGENTS.md 中**（可操作）：
```markdown
## API 更改后
1. 重新生成客户端：`pnpm run generate:api`
2. 检查类型错误：`pnpm tsc --noEmit`
```

## 重复模式检测

如果记录类似现有条目的内容：

1. **先搜索**：`grep -r "keyword" .learnings/`（在 Windows PowerShell 中使用 `Select-String`）
2. **链接条目**：在元数据中添加 `**另见**：ERR-20250110-001`
3. **提升优先级**如果问题一直重复
4. **考虑系统性修复**：重复问题通常表明：
   - 缺少文档（→ 提升到 CLAUDE.md 或 .github/copilot-instructions.md）
   - 缺少自动化（→ 添加到 AGENTS.md）
   - 架构问题（→ 创建技术债务工单）

## 简化和加强反馈循环

使用此工作流摄取来自 `simplify-and-harden`
技能的重复模式，并将其转化为持久的提示指导。

### 摄取工作流

1. 从任务摘要中读取 `simplify_and_harden.learning_loop.candidates`。
2. 对于每个候选，使用 `pattern_key` 作为稳定的去重键。
3. 在 `.learnings/LEARNINGS.md` 中搜索具有该键的现有条目：
   - `grep -n "Pattern-Key: <pattern_key>" .learnings/LEARNINGS.md`（在 Windows 上使用 `Select-String`）
4. 如果找到：
   - 增加 `重复计数`
   - 更新 `最后发现`
   - 添加 `另见` 链接到相关条目/任务
5. 如果未找到：
   - 创建新的 `LRN-...` 条目
   - 设置 `来源：simplify-and-harden`
   - 设置 `模式键`、`重复计数：1` 和 `首次发现`/`最后发现`

### 推广规则（系统提示反馈）

当所有条件都满足时，将重复模式推广到代理上下文/系统提示文件：

- `重复计数 >= 3`
- 在至少 2 个不同任务中看到
- 在 30 天窗口内发生

推广目标：
- `CLAUDE.md`
- `AGENTS.md`
- `.github/copilot-instructions.md`
- 当适用时，为 OpenClaw 工作区级别指导的 `SOUL.md` / `TOOLS.md`

将推广的规则写成短防护规则（在编码前/期间要做什么），
不是冗长的事件后记录。

## 定期审阅

在自然断点处审阅 `.learnings/`：

### 何时审阅
- 开始新的主要任务前
- 完成功能后
- 在具有过去学习的区域工作时
- 活跃开发期间每周一次

### 快速状态检查

在 Windows PowerShell 中：
```powershell
# 计算待处理项目
(Select-String -Pattern "Status\*\*: pending" .learnings/*.md).Count

# 列出待处理的高优先级项目
Select-String -Path .learnings/*.md -Pattern "Priority\*\*: high" -Context 5 | Where-Object { $_ -match "^## \[" }

# 查找特定区域的学习
Select-String -Path .learnings/*.md -Pattern "Area\*\*: backend"
```

或在 Git Bash 中：
```bash
# 计数待处理项目
grep -h "Status\*\*: pending" .learnings/*.md | wc -l

# 列出待处理的高优先级项目
grep -B5 "Priority\*\*: high" .learnings/*.md | grep "^## \["

# 查找特定区域的学习
grep -l "Area\*\*: backend" .learnings/*.md
```

### 审阅操作
- 解决已修复的项目
- 推广适用的学习
- 链接相关条目
- 升级重复问题

## 检测触发器

自动在你注意到以下情况时记录：

**纠正**（→ `correction` 类别的学习）：
- "不对..."
- "实际上，应该是..."
- "你关于...的说法错了"
- "那已经过时了..."

**功能请求**（→ 功能请求）：
- "你还能..."
- "我希望你能..."
- "有办法..."
- "你为什么不能..."

**知识缺口**（→ `knowledge_gap` 类别的学习）：
- 用户提供你不知道的信息
- 你参考的文档已过时
- API 行为与你的理解不同

**错误**（→ 错误条目）：
- 命令返回非零退出代码
- 异常或堆栈跟踪
- 意外输出或行为
- 超时或连接失败

## 优先级指南

| 优先级 | 何时使用 |
|--------|---------|
| `critical` | 阻止核心功能、数据丢失风险、安全问题 |
| `high` | 显著影响、影响常见工作流、重复问题 |
| `medium` | 中等影响、存在解决方案 |
| `low` | 轻微不便、边界情况、锦上添花 |

## 区域标签

用于按代码库区域过滤学习：

| 区域 | 范围 |
|------|------|
| `frontend` | UI、组件、客户端代码 |
| `backend` | API、服务、服务器端代码 |
| `infra` | CI/CD、部署、Docker、云 |
| `tests` | 测试文件、测试工具、覆盖范围 |
| `docs` | 文档、注释、README |
| `config` | 配置文件、环境、设置 |

## 最佳实践

1. **立即记录** - 问题发生后上下文最新鲜
2. **具体详细** - 未来的代理需要快速理解
3. **包含重现步骤** - 特别是对于错误
4. **链接相关文件** - 使修复更容易
5. **建议具体修复** - 不只是"调查"
6. **使用一致的类别** - 启用过滤
7. **积极推广** - 如有疑问，添加到 CLAUDE.md 或 .github/copilot-instructions.md
8. **定期审阅** - 陈旧的学习失去价值

## .gitignore 选项

**保持学习本地**（按开发人员）：
```gitignore
.learnings/
```

**跟踪仓库中的学习**（团队范围）：
不要添加到 .gitignore - 学习成为共享知识。

**混合**（跟踪模板，忽略条目）：
```gitignore
.learnings/*.md
!.learnings/.gitkeep
```

## 钩子集成

通过代理钩子启用自动提醒。这是**可选的** - 你必须显式配置钩子。

### 快速设置（Claude Code / Codex）

在你的项目中创建 `.claude/settings.json`：

```json
{
  "hooks": {
    "UserPromptSubmit": [{
      "matcher": "",
      "hooks": [{
        "type": "command",
        "command": "./skills/self-improvement/scripts/activator.sh"
      }]
    }]
  }
}
```

这在每个提示后注入学习评估提醒（约 50-100 个令牌开销）。

### 完整设置（含错误检测）

```json
{
  "hooks": {
    "UserPromptSubmit": [{
      "matcher": "",
      "hooks": [{
        "type": "command",
        "command": "./skills/self-improvement/scripts/activator.sh"
      }]
    }],
    "PostToolUse": [{
      "matcher": "Bash",
      "hooks": [{
        "type": "command",
        "command": "./skills/self-improvement/scripts/error-detector.sh"
      }]
    }]
  }
}
```

**注意：** 这些脚本是为 Unix/Linux 设计的。对于 Windows，请创建相应的 `.bat` 或 PowerShell 脚本版本。

### 可用钩子脚本

| 脚本 | 钩子类型 | 目的 |
|------|----------|------|
| `scripts/activator.sh` | UserPromptSubmit | 在任务后提醒评估学习 |
| `scripts/error-detector.sh` | PostToolUse (Bash) | 在命令错误时触发 |

详见 `references/hooks-setup.md` 了解详细配置和故障排除。

## 自动技能提取

当学习有价值足以成为可重用技能时，使用提供的帮助程序提取它。

### 技能提取标准

学习符合技能提取条件，当**任何**以下情况适用时：

| 标准 | 描述 |
|------|------|
| **重复** | 有 `另见` 链接到 2 个或更多类似问题 |
| **已验证** | 状态是 `resolved`，有有效修复 |
| **非显而易见** | 需要实际调试/调查才能发现 |
| **广泛适用** | 不是项目特定；在代码库中有用 |
| **用户标记** | 用户说"将其保存为技能"或类似 |

### 提取工作流

1. **识别候选**：学习符合提取标准
2. **运行帮助程序**（或手动创建）：

   在 Git Bash 中：
   ```bash
   ./skills/self-improvement/scripts/extract-skill.sh skill-name --dry-run
   ./skills/self-improvement/scripts/extract-skill.sh skill-name
   ```

   或在 Windows PowerShell 中手动创建：
   ```powershell
   New-Item -ItemType Directory -Path "skills\skill-name" -Force
   # 然后使用 SKILL-TEMPLATE.md 创建 SKILL.md
   ```

3. **自定义 SKILL.md**：用学习内容填充模板
4. **更新学习**：设置状态为 `promoted_to_skill`，添加 `Skill-Path`
5. **验证**：在新会话中读取技能以确保它是自包含的

### 手动提取

如果你更喜欢手动创建：

1. 创建 `skills/<skill-name>/SKILL.md`
2. 使用 `assets/SKILL-TEMPLATE.md` 中的模板
3. 遵循 [Agent Skills 规范](https://agentskills.io/specification)：
   - 带有 `name` 和 `description` 的 YAML frontmatter
   - 名称必须与文件夹名称匹配
   - 技能文件夹内没有 README.md

### 提取检测触发器

留意这些信号，学习应该成为技能：

**在对话中：**
- "将其保存为技能"
- "我一直遇到这个"
- "这对其他项目会有用"
- "记住这个模式"

**在学习条目中：**
- 多个 `另见` 链接（重复问题）
- 高优先级 + 已解决状态
- 类别：`best_practice`，广泛适用
- 用户反馈赞扬解决方案

### 技能质量门槛

在提取前，验证：

- [ ] 解决方案已测试且可工作
- [ ] 描述清晰，不需要原始上下文
- [ ] 代码示例是自包含的
- [ ] 没有项目特定的硬编码值
- [ ] 遵循技能命名约定（小写，连字符）

## 多代理支持

此技能跨不同AI编码代理工作，具有代理特定的激活。

### Claude Code

**激活**：钩子（UserPromptSubmit、PostToolUse）
**设置**：`.claude/settings.json`，具有钩子配置
**检测**：通过钩子脚本自动

### Codex CLI

**激活**：钩子（与 Claude Code 相同模式）
**设置**：`.codex/settings.json`，具有钩子配置
**检测**：通过钩子脚本自动

### GitHub Copilot

**激活**：手动（无钩子支持）
**设置**：添加到 `.github/copilot-instructions.md`：

```markdown
## 自我改进

解决非显而易见的问题后，考虑记录到 `.learnings/`：
1. 使用自改进技能的格式
2. 用另见链接相关条目
3. 将高价值学习提升为技能

在聊天中询问："我应该将其记录为学习吗？"
```

**检测**：会话结束时手动审阅

### OpenClaw

**激活**：工作区注入 + 代理间消息传递
**设置**：见上面的"OpenClaw 设置"部分
**检测**：通过会话工具和工作区文件

### 代理无关指导

无论使用哪个代理，当你执行自改进时：

1. **发现非显而易见的东西** - 解决方案不是立即的
2. **纠正自己** - 初始方法是错误的
3. **了解项目惯例** - 发现未记录的模式
4. **遇到意外错误** - 特别是如果诊断很困难
5. **找到更好的方法** - 改进了你的原始解决方案

### Copilot Chat 集成

对于 Copilot 用户，在相关时向你的提示添加这个：

> 完成此任务后，评估是否应使用自改进技能格式将任何学习记录到 `.learnings/`。

或使用快速提示：
- "记录到学习"
- "从此解决方案创建技能"
- "检查 .learnings/ 中的相关问题"
