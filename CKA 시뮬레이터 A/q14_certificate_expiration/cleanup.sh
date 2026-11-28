#!/usr/bin/env bash
# q14 — Check API server certificate expiry and prepare its renewal · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

rm -rf /opt/course/14
