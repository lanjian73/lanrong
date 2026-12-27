# Agent 接入包（安全模板）

本目录提供 Codex、OpenClaw 与 ChatGPT 使用 LANRONG 的接入约定。仓库目前是 Public，因此这里只能存放通用规则和空白模板；私人记忆必须留在独立私有存储中。

## 当前能做什么

- **共享读取**：客户端通过 Git 获取 `main` 上已审核的公开知识。
- **提出修改**：Agent 在独立分支准备变更并创建 Draft PR。
- **人工批准**：只有你检查差异并明确合并后，变更才成为正式共享知识。
- **同步**：客户端显式拉取 `main`；这不是实时推送。

## 接入状态的真实含义

网页仪表盘不是连接器，也不会替 AI 注入上下文。把下面的规则文件放进各 Agent 工作区，并授予该 Agent 对仓库的读取权限，才算完成本地接入。请逐个验证它能读到当前提交。

## Codex

1. 克隆仓库到本机。
2. 在 Codex 工作区中读取根目录 `AGENTS.md`；可将 `integrations/codex/AGENTS.md` 的规则合并到项目指令中。
3. 每次任务开始前执行 `git pull --ff-only origin main`。
4. 修改只能在独立分支，创建 Draft PR；不得自动合并。

## OpenClaw

1. 克隆仓库到 OpenClaw 可访问的本地目录。
2. 将 `integrations/openclaw/WORKSPACE.md` 中的规则加入 OpenClaw 工作区指令（例如工作区的 `AGENTS.md`）。
3. 先只授予读取能力；确认工作正常后，再考虑允许它创建提案分支。
4. 不要把聊天记录数据库、配置文件、环境变量或凭据同步进此仓库。

## ChatGPT

在已连接 GitHub 的 ChatGPT 会话中，明确要求读取 `lanjian73/lanrong` 的 `README.md`、`AGENTS.md` 和相关知识文件。要求提出变更时，只创建 Draft PR，不合并。不同 ChatGPT 会话是否能访问仓库，取决于该会话的 GitHub 连接授权。

**限制**：GitHub 连接不会自动同步 ChatGPT 内建 Memory；也不能保证每个新会话自动加载仓库内容。需要在相关会话中显式引用仓库。

## Windows / WSL 同步

可在仓库根目录运行：

- Windows PowerShell：`scripts/sync.ps1`
- WSL/Linux：`bash scripts/sync.sh`

脚本只检查工作区并快进拉取 `main`，不会提交、推送或合并任何记忆。
