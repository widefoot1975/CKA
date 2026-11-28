#!/usr/bin/env bash
# q11 — Mount one Secret as files and expose another as env vars · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
kubectl delete ns secret --ignore-not-found --wait=true
course_dir /opt/course/11
cat > /opt/course/11/secret1.yaml <<'EOF'
apiVersion: v1
kind: Secret
metadata:
  name: secret1
  namespace: default
type: Opaque
stringData:
  halt: |
    #!/bin/sh
    echo "shutting down the old service"
EOF
kubectl get ns secret 2>/dev/null || echo "namespace secret 없음 (정상)"
