#!/usr/bin/env bash
# q08 — Find out how each control plane component is run · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane → node01 순서로 root 로, 인자 없이 실행하면 사용법)
set -euo pipefail

rm -rf /opt/course/8
