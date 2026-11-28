#!/usr/bin/env bash
# p3 — Move new Services to a different Service CIDR · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
BK=/root/sa-p3-backup
M=/etc/kubernetes/manifests
kubectl -n default delete svc check-ip-service check-ip-service2 --ignore-not-found
kubectl -n default delete pod check-ip --ignore-not-found

if kubectl get servicecidr kubernetes -o jsonpath='{.metadata.deletionTimestamp}' 2>/dev/null | grep -q .; then
  echo "기본 ServiceCIDR kubernetes 가 Terminating 입니다. 새 범위를 유지하고 플래그도 그대로 둡니다."
  echo "옛 범위로 돌아가려면 kubernetes Service 를 포함해 옛 IP 를 쓰는 Service 를 정리해야 합니다."
  kubectl get servicecidr
  exit 0
fi

if [ -d "$BK" ]; then
  cp -a "$BK/kube-apiserver.yaml" "$BK/kube-controller-manager.yaml" $M/
  echo "매니페스트를 원래대로 돌렸습니다. API 서버가 다시 뜰 때까지 기다립니다..."
  sleep 20
  until kubectl get --raw /readyz >/dev/null 2>&1; do sleep 5; done
  rm -rf "$BK"
fi
kubectl get servicecidr -o name 2>/dev/null | grep -v '/kubernetes$' | xargs -r kubectl delete
kubectl get servicecidr 2>/dev/null || true
