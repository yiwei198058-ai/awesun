# 本机服务清单

## 系统

- macOS：12.7.6
- 架构：Intel x86_64
- 工作区：`/Users/office/AweSun`

## 核心工具

| 工具 | 状态 | 说明 |
| --- | --- | --- |
| VS Code | 已安装 | 中文界面，`code` 命令可用 |
| Codex CLI | 已安装 | 来自 OpenAI/ChatGPT VS Code 扩展 |
| Git | 已安装 | Homebrew Git 2.54.0：`~/.homebrew/bin/git`；全局用户名和邮箱已配置 |
| GitHub CLI | 已安装 | `gh` 可用 |
| Node.js/npm | 已安装 | 用户目录安装 |
| Python/pip | 已安装 | 来自 Xcode Command Line Tools |
| jq | 已安装 | 用户目录安装 |
| Homebrew | 已安装 | 用户目录版：`~/.homebrew/bin/brew` |
| Docker Desktop | 已安装 | 版本 4.34.3，适合当前 macOS |
| Docker CLI | 已安装 | `docker` 可用 |
| Docker Compose | 已安装 | `docker compose` 可用 |
| kubectl | 已安装 | 来自 Docker Desktop |

## Docker 状态

- Docker Desktop 路径：`/Applications/Docker.app`
- 安装包：`~/Downloads/codex-installers/Docker-4.34.3-170107.dmg`
- Docker socket：`~/.docker/run/docker.sock`
- 验证命令：

```bash
docker ps
docker info
docker compose version
```

## 健康检查

统一检查脚本：

```bash
tools/check-local-services.sh
```

## 已安装 Homebrew 公式

| 公式 | 版本 | 说明 |
| --- | --- | --- |
| git | 2.54.0 | 新版 Git，优先于系统 Apple Git |
| gettext | 1.0 | Git 依赖，从源码构建 |
| libunistring | 1.4.2 | gettext 依赖，从源码构建 |
| pcre2 | 10.47_1 | Git 依赖 |
| pkgconf | 2.5.1 | Git 构建依赖 |

## 已知限制

- GitHub API 通过 `gh api` 可用。
- GitHub HTTPS Git 传输仍可能卡在 `git-remote-https`；后续建议改用 SSH remote。

## 待登记服务

后续如果运行数据库、网站、API、自动化任务或 Docker Compose 项目，在这里登记：

| 服务 | 类型 | 端口 | 启动方式 | 状态 | 备注 |
| --- | --- | --- | --- | --- | --- |
| welcome-to-docker | Docker 容器 | 8088 -> 80 | Docker Desktop 示例容器 | 已停止 | 镜像：`docker/welcome-to-docker:latest`；2026-05-26 检查为 `Exited (255)` |
