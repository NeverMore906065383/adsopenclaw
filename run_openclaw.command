#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT_DIR"

if [[ ! -f .env ]]; then
  cp .env.example .env
fi

bash scripts/deploy_openclaw.sh
bash scripts/healthcheck_openclaw.sh || true

echo ""
echo "OpenClaw 已尝试启动。"
echo "项目路径: $ROOT_DIR"
echo "按任意键退出..."
read -r -n 1 _
