#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

echo "[INFO] 项目路径: ${ROOT_DIR}"

if ! command -v docker >/dev/null 2>&1; then
  echo "[ERROR] Docker 未安装，请先安装 Docker Desktop / Docker Engine。" >&2
  exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "[ERROR] 未检测到 Docker Compose v2，请先安装或启用 compose 插件。" >&2
  exit 1
fi

if ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker 服务未启动，请先启动 Docker。" >&2
  exit 1
fi

if [[ ! -f .env ]]; then
  cp .env.example .env
  echo "[INFO] 未检测到 .env，已基于 .env.example 自动创建。"
fi

DATA_DIR="$(awk -F= '/^OPENCLAW_DATA_DIR=/{print $2}' .env | tail -n1 | sed 's/[[:space:]]//g')"
DATA_DIR="${DATA_DIR:-./data}"
if [[ "${DATA_DIR}" = /* ]]; then
  mkdir -p "${DATA_DIR}"
else
  mkdir -p "${ROOT_DIR}/${DATA_DIR}"
fi

echo "[INFO] 正在启动 OpenClaw..."
docker compose up -d

echo "[INFO] 启动完成。你可以执行: bash scripts/healthcheck_openclaw.sh"
