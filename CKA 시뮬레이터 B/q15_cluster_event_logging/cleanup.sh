#!/usr/bin/env bash
# q15 — Capture events caused by killing kube-proxy · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

rm -rf /opt/course/15
