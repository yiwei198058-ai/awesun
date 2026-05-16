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
| Git | 已安装 | 全局用户名和邮箱已配置 |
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

## 待登记服务

后续如果运行数据库、网站、API、自动化任务或 Docker Compose 项目，在这里登记：

| 服务 | 类型 | 端口 | 启动方式 | 状态 | 备注 |
| --- | --- | --- | --- | --- | --- |
| 暂无 | - | - | - | - | - |
