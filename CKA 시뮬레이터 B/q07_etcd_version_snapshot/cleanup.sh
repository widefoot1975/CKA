#!/usr/bin/env bash
# q07 — Record the etcd version and take a snapshot · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
rm -f /var/lib/etcd/snap.db
rm -rf /opt/course/7
