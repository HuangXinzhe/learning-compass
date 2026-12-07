# Learning Compass

**Learning Compass** 是一个基于开放 Agent Skills 格式的学习技能。告诉 AI 你想学什么，它会先帮你看清知识版图，再陪你按自己的目标和基础逐步学习，并把值得留下的内容整理进 Markdown 笔记。

## 它能做什么

- **先看全貌：** 为一个陌生领域生成简洁的学习路线图，说明核心主题、先修关系和可选分支。
- **找到下一步：** 根据你的目标、基础和进度安排内容；每次聚焦一个小主题，允许随时跳转或调整路线。
- **边学边检验：** 用短问题、例子或小练习检查理解，并根据你的回答调整讲解。
- **留下可复用笔记：** 把关键概念、进度、未解决问题和下一步持续记入 Markdown；也可以按你的要求原样添加个人笔记。
- **兼容多种 Agent：** 核心文件遵循开放的 `SKILL.md` 格式，可安装到 Codex、Claude Code、WorkBuddy 等支持 Agent Skills 的环境。

## 安装

### Codex

用户级安装（对自己的项目生效）：

```bash
mkdir -p ~/.agents/skills/learning-compass
git clone https://github.com/HuangXinzhe/learning-compass.git ~/.agents/skills/learning-compass
```

如果目标目录已存在，先选择另一个目录，或更新已有克隆，不要重复克隆到同一路径。项目级安装时，把路径改为项目内的 `.agents/skills/learning-compass`。重新开始一个 Codex 会话以加载技能。

### Claude Code

用户级安装：

```bash
mkdir -p ~/.claude/skills/learning-compass
git clone https://github.com/HuangXinzhe/learning-compass.git ~/.claude/skills/learning-compass
```

项目级安装时，把路径改为仓库中的 `.claude/skills/learning-compass`。安装后在 Claude Code 中运行 `/skills` 查看，或输入 `/learning-compass` 显式调用。

### WorkBuddy

在 WorkBuddy 的「技能」管理/导入界面上传本仓库的 ZIP 包，或导入包含 `SKILL.md` 的技能文件夹。若你的 WorkBuddy / CodeBuddy 环境启用项目级技能目录，也可以把本仓库克隆到项目中的 `.codebuddy/skills/learning-compass`。导入后在技能列表启用，或直接说“用 Learning Compass 帮我学……”。具体菜单名称会随版本和部署方式变化。

### 其他 Agent Skills 兼容工具

把本仓库克隆或下载到该工具的技能目录，并确保 `SKILL.md` 位于技能目录的根部。查阅对应工具文档，确认它支持开放的 Agent Skills 格式及其技能目录；必要时重新加载会话。

> 以上命令用于 macOS/Linux shell。Windows 用户可在对应 Agent 的用户级技能目录下创建 `learning-compass` 文件夹，再将本仓库文件复制进去。不同产品的发现路径和导入入口不同，但技能内容保持相同。

## 使用

安装后可以直接说：

- “我想系统了解机器学习，但数学基础一般，帮我规划并从第一步开始。”
- “用 Learning Compass 带我入门宏观经济学，每次学一点，最后留一份 Markdown 笔记。”
- “继续上次的统计学学习，先根据笔记检查进度。”
- “把刚才关于过拟合的总结和我补充的这个例子记进笔记：……”

默认情况下，支持文件操作的 Agent 会将笔记放在当前项目的 `learning-notes/` 目录；你可以指定其他路径。无法访问文件时，技能会给出可复制到笔记中的 Markdown 内容，并如实说明没有写入文件。

## 文件结构

```text
learning-compass/
├── SKILL.md
├── README.md
├── LICENSE
└── note-template.md
```

## 兼容性说明

本技能采用通用 `SKILL.md` 核心，不依赖特定模型、联网搜索或某个 Agent 的专用 API。路线图优先使用 Mermaid；客户端不能渲染时，会改用文本大纲。实际写入笔记取决于宿主 Agent 是否提供当前工作区的文件读写能力。

## License

[MIT](LICENSE)。可以免费使用、复制、修改和分发。

---

## English

**Learning Compass** is an open-format Agent Skill for learning unfamiliar subjects. It creates a compact concept roadmap, teaches one useful step at a time, checks understanding with recall or practice, and maintains concise Markdown notes—including learner-provided additions.

Install it by cloning this repository into your agent's skill folder. Common paths are `~/.agents/skills/learning-compass` for Codex, `~/.claude/skills/learning-compass` for Claude Code, and a folder import or `.codebuddy/skills/learning-compass` for supported WorkBuddy/CodeBuddy environments. See the Chinese installation steps above; paths vary by product and deployment.

Try: “Use Learning Compass to help me learn machine learning from the basics. I have limited math background; make a roadmap, teach me step by step, and keep concise Markdown notes.”
