# OpenClaw「龙虾」本地部署（Docker 版）

## 0. 不想输入命令行（Mac 双击版）

如果你是 Mac 用户，不想手动敲命令：

- 双击 `run_openclaw.command`：自动启动 OpenClaw
- 双击 `stop_openclaw.command`：自动停止 OpenClaw

> 首次双击若提示权限，先在终端执行一次：`chmod +x *.command scripts/*.sh`

这是一个可直接落地的本地部署模板，目标是让你在自己的电脑上快速跑起来 OpenClaw 服务。

> 说明：不同发行版本镜像名可能不同，这里把镜像做成可配置项（默认 `ghcr.io/openclaw/openclaw:latest`）。

## 1. 前置要求

- Docker 24+
- Docker Compose v2+
- 可用端口：`11434`（OpenClaw API）

## 2. 本地路径与一键启动

进入项目目录后执行：

```bash
cp .env.example .env
bash scripts/deploy_openclaw.sh
```

脚本会打印当前项目绝对路径（`[INFO] 项目路径: ...`），并在该目录下读取 `docker-compose.yml`、`.env`，自动创建数据目录。

## 3. 启动后访问

- 健康检查：`http://localhost:11434/health`
- API 根地址：`http://localhost:11434`

## 4. 常用命令

```bash
# 查看日志
bash scripts/logs_openclaw.sh

# 健康检查
bash scripts/healthcheck_openclaw.sh

# 停止服务
bash scripts/stop_openclaw.sh
```

## 5. 常见问题

### 报错：Docker 未安装/未启动

`deploy_openclaw.sh` 会在启动前检查：

- `docker` 命令是否存在
- `docker compose` 插件是否可用
- Docker daemon 是否已启动

按报错提示修复后重新执行：

```bash
bash scripts/deploy_openclaw.sh
```

### 端口冲突

修改 `.env` 中的 `OPENCLAW_PORT`，再重启：

```bash
bash scripts/stop_openclaw.sh
bash scripts/deploy_openclaw.sh
```

### 镜像拉取失败

- 检查网络是否可访问镜像仓库。
- 把 `.env` 中的 `OPENCLAW_IMAGE` 换成你实际可用的 OpenClaw「龙虾」镜像。
