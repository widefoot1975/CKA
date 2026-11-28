#!/usr/bin/env bash
# q05 — Scripts that list pods sorted by age and by UID · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
course_dir /opt/course/5
ls -ld /opt/course/5
