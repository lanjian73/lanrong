# lanrong — 跨 AI 共享知识中枢

本仓库定义跨 AI 助手共享知识的**公开安全层**与协作流程。目标是让 ChatGPT、Codex、OpenClaw 等 Agent 使用一致的规则、项目结构和已审核知识。

> **重要：仓库当前为 Public。** 这里仅放通用规范、空白模板和确认可公开的脱敏资料。真实个人档案、私人项目资料、服务器信息和凭据必须放在独立的本地私有区或私有仓库。

## 核心原则：提议 — 审核 — 合并

**Agent 不直接把记忆写入正式主分支。** 所有记忆变更必须先形成提案（建议使用独立分支和 Pull Request），由用户检查差异并明确批准后才合并到 `main`。没有批准就保持为草案，不得视为正式记忆。

## 目录导航

- [AGENTS.md](AGENTS.md)：所有 Agent 必须遵守的协作协议
- [MEMORY/README.md](MEMORY/README.md)：记忆生命周期与审核标准
- [PROPOSALS/README.md](PROPOSALS/README.md)：记忆提案收件箱和流程
- [PROPOSALS/TEMPLATE.md](PROPOSALS/TEMPLATE.md)：提案模板
- [PROFILE.template.md](PROFILE.template.md)：个人档案空白模板
- [PROJECT.template.md](PROJECT.template.md)：项目档案空白模板
- [PROJECTS/README.md](PROJECTS/README.md)：项目知识组织方式
- [PRIVATE/README.md](PRIVATE/README.md)：本地私有区说明
- [SECURITY.md](SECURITY.md)：公开仓库安全规则
- [INTEGRATION.md](INTEGRATION.md)：ChatGPT、Codex、OpenClaw 接入说明
- [SYNC-PROTOCOL.md](SYNC-PROTOCOL.md)：跨 Agent 读写与审核协议

## 推荐使用方式

1. 各 Agent 先读取本仓库的规则和相关公开知识。
2. Agent 完成工作后，只提出值得长期保存的记忆候选。
3. 用户确认内容准确且允许公开后，Agent 才能把脱敏提案放到分支/PR。
4. 用户审查 Files changed；批准并合并后，才成为共享正式知识。
5. 各设备和 Agent 定期 pull/fetch，获取已合并版本。

## 重要能力边界

GitHub 是共享文件源，不会自动同步 ChatGPT 内建记忆，也不会自动让所有 Agent 获得仓库访问权。Codex、OpenClaw 需要在本地配置仓库读取；ChatGPT 可在当前已授权的 GitHub 连接范围内读取或提出变更。具体能力取决于每个客户端的连接和权限。
