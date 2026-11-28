#!/usr/bin/env bash
# p1 — Collect etcd TLS settings from its static pod · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

rm -rf /opt/course/p1
