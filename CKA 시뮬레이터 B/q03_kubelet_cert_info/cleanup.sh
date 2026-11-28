#!/usr/bin/env bash
# q03 — Read issuer and key usage of the kubelet certificates · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

rm -rf /opt/course/3
