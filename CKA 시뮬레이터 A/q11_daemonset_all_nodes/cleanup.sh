#!/usr/bin/env bash
# q11 — DaemonSet that also runs on control plane nodes · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl -n project-tiger delete daemonset ds-important --ignore-not-found
