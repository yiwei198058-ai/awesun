# 本机智能体服务工程总纲

## 目标

本仓库用于管理这台 Mac 上的 Codex/VS Code/Docker/Homebrew 等本机开发服务，让后续工作按工程化方式推进：有总纲、有记忆、有服务清单、有变更记录，并使用 Git 管理。

## 工作原则

- 先检查现状，再执行改动。
- 优先使用本机已配置工具，不重复安装。
- 对系统级变更保持谨慎；需要密码或许可确认的动作由用户本人完成。
- 重要配置写入文件，避免只靠聊天记录。
- 每次完成一项工作后，更新记忆或服务清单。
- 能验证就验证，用命令输出确认结果。

## 仓库文件

- `README.md`：本总纲文件，说明目标、原则和入口。
- `AGENTS.md`：智能体执行规范，给 Codex/后续智能体读取。
- `MEMORY.md`：本机环境和长期规则记忆。
- `SERVICES.md`：本机服务、工具和状态清单。
- `tools/`：本机工具安装、检查和维护脚本。

## 当前本机能力

- VS Code 中文界面和常用扩展已配置。
- Codex CLI 可用。
- Node.js/npm、Python/pip、Git/GitHub CLI、jq 可用。
- Homebrew 用户目录版可用。
- Docker Desktop 4.34.3、Docker CLI、Docker Compose、kubectl 可用。

## 标准推进流程

1. 读取 `README.md`、`AGENTS.md`、`MEMORY.md`、`SERVICES.md`。
2. 用命令检查当前状态。
3. 制定最小可执行改动。
4. 修改文件或配置。
5. 运行验证命令。
6. 更新 `MEMORY.md` 或 `SERVICES.md`。
7. 用 Git 记录变更。

## 常用验证命令

```bash
codex --version
code --version
node --version
npm --version
git --version
gh --version
python3 --version
pip3 --version
jq --version
brew --version
docker --version
docker compose version
docker ps
```

也可以直接运行：

```bash
tools/check-local-services.sh
```
