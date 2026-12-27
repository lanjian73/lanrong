# lanrong

一个面向多种 AI 助手的个人知识与协作档案框架。

> **公开仓库声明：** 本仓库当前为 Public。任何提交都可能被任何人查看、复制和索引。这里仅放置通用规范、空白模板和经过审核的脱敏资料，不存放真实个人档案或私密项目数据。

## 目录

- [AGENTS.md](AGENTS.md)：所有 AI Agent 通用协作规则
- [SECURITY.md](SECURITY.md)：公开仓库安全边界
- [PROFILE.template.md](PROFILE.template.md)：个人档案空白模板
- [PROJECT.template.md](PROJECT.template.md)：项目档案空白模板
- [MEMORY/README.md](MEMORY/README.md)：记忆管理与更新流程
- [INTEGRATION.md](INTEGRATION.md)：本地 Agent 接入建议

## 使用原则

1. 先阅读 `AGENTS.md` 和相关文件，再开始任务。
2. 只把长期有用、经过确认且适合公开的信息写入仓库。
3. 任何真实个人信息、私密配置和凭据都留在本地私有存储。
4. 对不确定、过期或互相矛盾的信息，标注待确认，不自行猜测。
5. 每次修改使用清晰的 Git 提交说明，便于审查和回滚。

## 建议工作流

本地克隆仓库 → Agent 读取规则和相关档案 → 完成任务 → 提出记忆变更 → 人工审核脱敏 → 提交 Git。

本仓库不会自动与 ChatGPT 内建记忆或其他 AI 平台双向同步；各客户端需要通过其自身支持的 Git、文件或连接器能力接入。
