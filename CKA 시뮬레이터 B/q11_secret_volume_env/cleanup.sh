#!/usr/bin/env bash
# q11 — Mount one Secret as files and expose another as env vars · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete ns secret --ignore-not-found
rm -rf /opt/course/11
