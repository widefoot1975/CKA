#!/usr/bin/env bash
# q02 — Install an operator with Helm and create its custom resource · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
# 0) helm 이 없으면 설치 (Killercoda 에는 보통 있다)
command -v helm >/dev/null || curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# 1) 차트 저장소 — 이미 있으면 갱신만
helm repo add minio https://operator.min.io >/dev/null 2>&1 || true
helm repo update minio >/dev/null

# 2) 이전 실습 흔적 정리
helm -n minio uninstall minio-operator >/dev/null 2>&1 || true
kubectl delete ns minio --ignore-not-found --wait=true

# 3) 고칠 Tenant 매니페스트
D=/opt/course/2
course_dir "$D"
cat > "$D/minio-tenant.yaml" <<'EOF'
apiVersion: minio.min.io/v2
kind: Tenant
metadata:
  name: tenant
  namespace: minio
spec:
  features:
    bucketDNS: false
  image: quay.io/minio/minio:latest
  pools:
  - name: pool-0
    servers: 1
    volumesPerServer: 1
    volumeClaimTemplate:
      metadata:
        name: data
      spec:
        accessModes: ["ReadWriteOnce"]
        resources:
          requests:
            storage: 1Gi
  requestAutoCert: false
EOF

# 4) 시작 상태 확인: 차트는 검색되고 namespace minio 는 없다
helm search repo minio/operator
kubectl get ns minio 2>/dev/null || echo "namespace minio 없음 (정상)"
