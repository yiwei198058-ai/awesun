# 本机记忆规则

## 本机环境

- 机器系统：macOS 12.7.6，Intel x86_64。
- 当前工作区：`/Users/office/AweSun`。
- 当前工作区已作为本机智能体服务工程管理。
- VS Code 已切换中文界面，并安装中文语言包。
- Codex、VS Code、Node.js、npm、Git、GitHub CLI、Python、pip、jq、Homebrew、Docker CLI、Docker Compose、kubectl 已配置。
- Git 优先使用 Homebrew 版本：`~/.homebrew/bin/git`，当前为 `git 2.54.0`。
- Homebrew 使用用户目录安装：`~/.homebrew/bin/brew`，不是系统默认 `/usr/local/bin/brew`。
- 常用用户命令目录：`~/.local/bin`，已加入 bash/zsh PATH。

## 工程化推进规则

- `README.md` 是总纲入口。
- `AGENTS.md` 是智能体执行规范。
- `SERVICES.md` 是本机服务清单。
- 每次新增工具、服务、长期规则或本机限制，都更新对应文件。
- 每次重要变更后使用 Git 记录。

## Docker 规则

- 这台机器不能使用最新版 Docker Desktop，因为最新版要求 macOS 14；当前安装的是适合本机的 Docker Desktop 4.34.3。
- Docker Desktop 已安装在 `/Applications/Docker.app`。
- Docker CLI 可用：`docker 27.2.0`。
- Docker Compose 可用：`docker compose v2.29.2`。
- Docker 当前使用用户目录 socket：`~/.docker/run/docker.sock`，不要强制依赖 `/var/run/docker.sock`。
- 不要随意升级 Docker Desktop 到最新版，除非 macOS 也升级到 Docker 当前支持的版本。

## Docker 适合完成的工作

- 运行项目依赖环境，避免污染本机系统。
- 启动数据库和基础服务，例如 Redis、PostgreSQL、MySQL、MongoDB、Nginx。
- 运行带 `docker compose.yml` 的开源项目。
- 打包 Node/Python/API/网站项目为镜像。
- 在本地测试部署流程。
- 配合 VS Code 的 Docker 扩展查看容器、镜像、日志。

## Docker 使用限制

- 第一次运行某些镜像需要联网拉取，网络慢时要耐心等待或换镜像源。
- 本机适合开发、测试、轻量服务；不适合重型 AI 大模型训练。
- 如果 Docker daemon 不可用，先打开 Docker Desktop，等待状态变成 running，再执行 `docker ps` 验证。

## Git 规则

- Git 全局用户名和邮箱已经配置。
- 当前仓库远端：`https://github.com/yiwei198058-ai/awesun.git`。
- `gh` 已登录 GitHub 账号 `yiwei198058-ai`，GitHub API 可用。
- 2026-05-17 发现：即使安装 Homebrew Git 2.54.0 后，GitHub HTTPS 的 `git fetch` / `git ls-remote` 仍可能卡在 `git-remote-https`；需要同步远端内容时可临时使用 `gh api`，长期建议改用 SSH remote。
- 提交代码前可以用以下命令确认：

```bash
git config --global user.name
git config --global user.email
```

## 安装包位置

- Docker 安装包保留在：`~/Downloads/codex-installers/Docker-4.34.3-170107.dmg`。
