# 智能体执行规范

## 使命

在本机持续推进开发服务、工具链和项目工作，保持环境可理解、可验证、可回滚。

## 启动检查

每次开始本仓库任务时，先查看：

- `README.md`
- `MEMORY.md`
- `SERVICES.md`
- `git status --short --branch`

## 执行规则

- 不凭记忆假设环境状态；关键工具先运行版本检查。
- 不随意升级 Docker Desktop。当前 macOS 是 12.7.6，最新版 Docker Desktop 不适合本机。
- Homebrew 使用 `~/.homebrew/bin/brew`，不是 `/usr/local/bin/brew`。
- 用户命令优先放在 `~/.local/bin`。
- Docker 使用用户目录 socket，不强制依赖 `/var/run/docker.sock`。
- 涉及系统密码、许可协议、Apple 安全确认时，由用户本人确认。
- 文件改动应集中、清晰，避免无关重构。
- 每次新增服务、安装工具或改变规则，都更新 `SERVICES.md` 或 `MEMORY.md`。

## Git 规则

- 工作前查看 `git status --short --branch`。
- 不覆盖用户未提交改动。
- 一组相关改动完成并验证后再提交。
- 提交信息使用简洁中文或英文，说明实际变更。

## Docker 规则

- Docker Desktop 当前版本：4.34.3。
- CLI 当前版本：Docker 27.2.0。
- Compose 当前版本：v2.29.2。
- 首次或异常时先执行：

```bash
open -a Docker
docker ps
docker info
```

## 记忆更新规则

需要更新 `MEMORY.md` 的情况：

- 本机系统、关键工具版本、安装路径发生变化。
- 新增长期规则。
- 发现本机限制或兼容性问题。

需要更新 `SERVICES.md` 的情况：

- 新增/删除服务。
- 改变服务状态、端口、启动方式。
- 新增 Docker Compose 项目。

