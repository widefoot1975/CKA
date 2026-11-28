#!/usr/bin/env bash
# q08 — Find out how each control plane component is run · 사전 환경 설정
# 실행: bash setup.sh   (controlplane → node01 순서로 root 로, 인자 없이 실행하면 사용법)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
course_dir /opt/course/8
ls -ld /opt/course/8
