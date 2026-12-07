# Learning Compass — 学习罗盘

Learning Compass 是一个开放格式的 Agent Skill，帮助你建立陌生领域的知识地图，按适合自己的顺序逐步学习，并把重要内容整理成可持续更新的 Markdown 笔记。

## 它能做什么

- **先看全貌：** 生成简洁的知识路线图，标出核心主题、先修关系和可选分支。
- **知道下一步：** 根据你的目标、基础和进度安排内容；可以跳过、暂停或随时调整路线。
- **边学边检验：** 每次聚焦一个概念，通过回忆题、例子或小练习检查理解，并据此调整讲解。
- **留下可复习笔记：** 持续记录关键知识、学习进度、未解决的问题和下一步，也会保留你要求加入的个人内容。
- **跨 Agent 使用：** 核心遵循开放的 SKILL.md 格式，不依赖某个模型或专有 API。

## 安装通用 Skill

### Codex

~~~bash
git clone https://github.com/HuangXinzhe/learning-compass.git ~/.codex/skills/learning-compass
~~~

重新开始 Codex 会话以加载技能。若目录已存在，请更新已有副本。只对一个项目生效时，将技能放在项目的 .agents/skills/learning-compass/ 下。

### Claude Code

~~~bash
git clone https://github.com/HuangXinzhe/learning-compass.git ~/.claude/skills/learning-compass
~~~

安装后运行 /skills 查看，或直接调用 /learning-compass。只对单个项目生效时，可使用项目内的 .claude/skills/learning-compass/。

### WorkBuddy / CodeBuddy

在产品的「技能」管理或导入界面导入本仓库文件夹或 ZIP，确保导入的技能根目录里有 SKILL.md。若当前部署支持项目级技能目录，也可使用 .codebuddy/skills/learning-compass/。菜单名称会随产品版本变化。

### 其他兼容 Agent Skills 的工具

将本仓库克隆或复制到该工具的技能目录，并确保 SKILL.md 位于技能目录根部，然后按产品说明重新加载。Windows 用户可在 Agent 的用户级技能目录创建 learning-compass 文件夹并复制仓库文件。

## Codex 插件与「+」菜单

通用 Skill 安装只提供学习流程，不会注册插件菜单。要在 Codex 桌面端的插件目录和「+」菜单中使用带品牌图标的插件，请先克隆本仓库，然后在仓库根目录运行对应脚本：

~~~bash
bash ./install-codex.sh
~~~

Windows PowerShell：

~~~powershell
pwsh -ExecutionPolicy Bypass -File .\install-codex.ps1
~~~

脚本会将本仓库注册为本机 Codex 插件 marketplace，并安装 Learning Compass。也可以手动运行：

~~~bash
codex plugin marketplace add HuangXinzhe/learning-compass --ref master
codex plugin add learning-compass@learning-compass
~~~

安装后重启 Codex 桌面端，在「+」菜单或插件目录中选择 Learning Compass。界面名称会因产品版本而异。插件源位于 codex-plugin/，仓库 marketplace 清单会随安装自动发现它。

这个 GitHub marketplace 为仓库用户提供本地安装入口，不等于 OpenAI 公共插件目录上架。若要让所有人直接在公共目录搜索安装，还需要单独提交审核并发布。Claude Code 和 WorkBuddy 使用上面的通用 Skill 安装方式。

## 使用示例

- “我想从零开始了解机器学习，数学基础一般。请先画一张学习路线图，再从第一步带我学。”
- “用 Learning Compass 带我入门宏观经济学，每次讲一点，并持续整理 Markdown 笔记。”
- “根据我的统计学笔记继续学习，先帮我回顾进度，再建议下一步。”
- “把你刚才对过拟合的简短总结和我补充的这个例子都记进笔记：……”

有文件读写能力时，默认把笔记放在当前项目的 learning-notes/<主题>.md。你可以指定其他路径。没有文件写入能力时，Skill 会提供可直接复制的 Markdown，并说明没有实际写入文件。

## 文件与许可

- SKILL.md：通用学习流程和 Agent 指令
- note-template.md：累积式学习笔记模板
- codex-plugin/：带指南针与书本图标、青绿色品牌色的 Codex 插件源
- learning-compass-plugin-0.2.1.zip：插件包归档
- PRIVACY.md / TERMS.md：插件隐私说明和使用条款

本项目采用 MIT License，可免费使用、修改和分发，详见 LICENSE。

## English summary

Learning Compass maps an unfamiliar subject, teaches one useful idea at a time, checks understanding with recall or practice, and keeps concise cumulative Markdown notes. Install the portable skill in Codex, Claude Code, WorkBuddy, or another Agent Skills-compatible tool. Codex users can run install-codex.sh on macOS/Linux or install-codex.ps1 on Windows to register this repository as a local plugin marketplace and install the branded plugin. Restart the Codex desktop app, then select Learning Compass from the plugin directory or the + menu. A local GitHub marketplace is separate from publication in the universal public plugin directory, which requires review.
