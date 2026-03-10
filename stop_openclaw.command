#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT_DIR"

bash scripts/stop_openclaw.sh

echo ""
echo "OpenClaw 已停止（如果之前已启动）。"
echo "项目路径: $ROOT_DIR"
echo "按任意键退出..."
read -r -n 1 _
