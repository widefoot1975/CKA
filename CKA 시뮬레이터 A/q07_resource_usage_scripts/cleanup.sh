#!/usr/bin/env bash
# q07 — Scripts that report node and pod resource usage · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

D=/opt/course/7
rm -rf "$D" 2>/dev/null || sudo rm -rf "$D"
