#!/usr/bin/env bash
# q10 — Retained StorageClass and a PVC for a backup Job · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
# 1) Local Path Provisioner — 없을 때만 설치
if ! kubectl get sc -o jsonpath='{.items[*].provisioner}' | grep -q rancher.io/local-path; then
  kubectl apply -f https://raw.githubusercontent.com/rancher/local-path-provisioner/v0.0.30/deploy/local-path-storage.yaml
  kubectl -n local-path-storage rollout status deploy local-path-provisioner --timeout=180s
fi

# 2) 이전 실습 흔적 정리 (Retain 이라 PV 가 남는다)
kubectl delete ns project-bern --ignore-not-found --wait=true
kubectl delete sc local-backup --ignore-not-found
kubectl get pv -o jsonpath='{range .items[?(@.spec.claimRef.namespace=="project-bern")]}{.metadata.name}{"\n"}{end}' \
  | xargs -r kubectl delete pv
kubectl create ns project-bern

# 3) 고칠 Job
course_dir /opt/course/10
cat > /opt/course/10/backup.yaml <<'EOF'
apiVersion: batch/v1
kind: Job
metadata:
  name: backup
  namespace: project-bern
spec:
  backoffLimit: 0
  template:
    spec:
      restartPolicy: Never
      volumes:
      - name: backup
        emptyDir: {}
      containers:
      - name: backup
        image: busybox:1
        command: ["sh", "-c", "touch /backup/backup-$(date +%Y%m%d-%H%M%S).tar.gz && ls -l /backup && sleep 10"]
        volumeMounts:
        - name: backup
          mountPath: /backup
EOF

# 시작 상태 확인
kubectl get sc
kubectl -n project-bern get job,pvc
