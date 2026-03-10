#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

PORT="${OPENCLAW_PORT:-11434}"
if [[ -f .env ]]; then
  PORT="$(awk -F= '/^OPENCLAW_PORT=/{print $2}' .env | tail -n1 | sed 's/[[:space:]]//g')"
fi

URL="http://127.0.0.1:${PORT}/health"
echo "[INFO] 项目路径: ${ROOT_DIR}"
echo "[INFO] 检查: ${URL}"

if curl -fsS --max-time 5 "${URL}" >/dev/null; then
  echo "[OK] OpenClaw 服务健康。"
else
  echo "[WARN] 健康检查未通过，请查看日志: bash scripts/logs_openclaw.sh" >&2
  exit 1
fi
