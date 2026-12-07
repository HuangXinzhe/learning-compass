# Learning Compass — 学习罗盘

Learning Compass 是一个开放格式的 Agent Skill，帮助你建立陌生领域的知识地图，按适合自己的顺序逐步学习，并把重要内容整理成可持续更新的 Markdown 笔记。

## 它能做什么

- **先看全貌：** 生成简洁的知识路线图，标出核心主题、先修关系和可选分支。
- **知道下一步：** 根据你的目标、基础和进度安排内容；可以跳过、暂停或随时调整路线。
- **边学边检验：** 每次聚焦一个概念，通过回忆题、例子或小练习检查理解，并据此调整讲解。
- **留下可复习笔记：** 持续记录关键概念、学习进度、未解决的问题和下一步，也会保留你要求加入的个人内容。
- **跨 Agent 使用：** 核心遵循开放的 SKILL.md 格式，不依赖某个模型或专有 API。

## 安装通用 Skill

### Codex

~~~bash
mkdir -p ~/.codex/skills/learning-compass
git clone https://github.com/HuangXinzhe/learning-compass.git ~/.codex/skills/learning-compass
~~~

如果目标目录已经存在，请更新已有副本，不要重复克隆覆盖。只对单个项目生效时，把技能放在项目的 [.agents/skills/learning-compass/](.agents/skills/learning-compass/) 下。重新开始一个 Codex 会话以加载更新。

### Claude Code

~~~bash
mkdir -p ~/.claude/skills/learning-compass
git clone https://github.com/HuangXinzhe/learning-compass.git ~/.claude/skills/learning-compass
~~~

只对单个项目生效时，使用项目内的 .claude/skills/learning-compass/。安装后运行 /skills 查看，或直接调用 /learning-compass。

### WorkBuddy / CodeBuddy

在产品的「技能」管理或导入界面导入本仓库文件夹或 ZIP，确保导入的技能根目录里有 SKILL.md。若当前部署支持项目级技能目录，也可使用 .codebuddy/skills/learning-compass/。具体入口名称会随版本变化。

### 其他兼容 Agent Skills 的工具

将本仓库克隆或复制到该工具的技能目录，并确保 SKILL.md 位于技能目录根部，然后按产品说明重新加载。Windows 用户可以在对应 Agent 的用户级技能目录创建 learning-compass 文件夹并复制仓库文件。

## Codex / ChatGPT 插件包与「+」菜单

仓库提供 [Learning Compass 插件包 v0.2.1](learning-compass-plugin-0.2.1.zip)，包含定制的指南针与书本图标，以及青绿色品牌色。插件 ZIP 可直接下载后从 Codex 或 ChatGPT 的插件导入入口安装。

把仓库安装为 Skill 会让 Agent 获得学习流程，但不会自动注册插件菜单。你的个人云端插件已安装到创建者账号；要让其他人能在共享的「+」菜单中搜索到它，还需要提交并通过 OpenAI 插件目录审核。目前公开目录 listing 尚未发布。在支持插件的 Codex 任务视图中，可从 **Sources → Use plugins** 选择已安装的插件；不同产品界面、套餐和工作区设置可能影响插件是否可用。

## 使用示例

- “我想从零开始了解机器学习，数学基础一般。请先画一张学习路线图，再从第一步带我学。”
- “用 Learning Compass 带我入门宏观经济学，每次讲一点，并持续整理 Markdown 笔记。”
- “根据我的统计学笔记继续学习，先帮我回顾进度，再建议下一步。”
- “把你刚才对过拟合的简短总结和我补充的这个例子都记进笔记：……”

有文件读写能力时，默认把笔记放在当前项目的 learning-notes/<主题>.md。你可以指定其他路径。没有文件写入能力时，Skill 会提供可直接复制的 Markdown，并说明没有实际写入文件。

## 文件与许可

- `SKILL.md`：学习流程和 Agent 指令
- `note-template.md`：累积式学习笔记模板
- `learning-compass-plugin-0.2.1.zip`：带品牌图标和颜色的 OpenAI 插件包
- `PRIVACY.md` / `TERMS.md`：插件隐私说明和使用条款

本项目采用 MIT License，可免费使用、修改和分发，详见 [LICENSE](LICENSE)。

## English summary

Learning Compass maps an unfamiliar subject, teaches one useful idea at a time, checks understanding with recall or practice, and keeps concise cumulative Markdown notes. Install the portable skill in `~/.codex/skills/learning-compass` for Codex or `~/.claude/skills/learning-compass` for Claude Code; WorkBuddy users can import the skill folder or ZIP. The plugin bundle includes a custom icon and teal branding. Installing the repository as a skill does not register the plugin in the + menu. A public Codex/ChatGPT plugin listing requires separate review and publication.
