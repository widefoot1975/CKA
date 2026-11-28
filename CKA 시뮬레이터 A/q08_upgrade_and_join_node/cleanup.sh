#!/usr/bin/env bash
# q08 — Bring an outdated node to the control plane version and join it · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane → node01 순서로 root 로, 인자 없이 실행하면 사용법)
set -euo pipefail

export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
NODE=${NODE:-node01}
LABELS=/root/sa08-node-labels
[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }

case "${1:-}" in
worker)
  # kubelet·kubectl 을 kubeadm 과 같은 버전으로 맞춘다
  CUR=$(kubeadm version -o short | sed 's/^v//')
  PKG=$(apt-cache madison kubelet | awk '{print $3}' | grep "^$CUR-" | head -1)
  if [ -n "$PKG" ]; then
    apt-mark unhold kubelet kubectl >/dev/null
    apt-get install -y -qq --allow-downgrades "kubelet=$PKG" "kubectl=$PKG"
    apt-mark hold kubelet kubectl >/dev/null
    systemctl daemon-reload && systemctl restart kubelet
  fi
  kubelet --version
  [ -f /etc/kubernetes/kubelet.conf ] || echo "아직 join 전입니다. controlplane 에서 bash cleanup.sh cp 로 join 명령을 받으세요"
  ;;
cp)
  if ! kubectl get node "$NODE" >/dev/null 2>&1; then
    echo "$NODE 가 아직 join 되지 않았습니다. $NODE 에서 아래 명령을 root 로 실행한 뒤 다시 cleanup.sh cp 를 실행하세요"
    kubeadm token create --print-join-command
    exit 0
  fi
  if [ -f "$LABELS" ]; then
    while read -r l; do [ -n "$l" ] && kubectl label node "$NODE" "$l" --overwrite >/dev/null; done < "$LABELS"
    rm -f "$LABELS"
  fi
  kubectl uncordon "$NODE" >/dev/null 2>&1 || true
  kubectl get nodes -o wide
  ;;
*)
  echo "사용법: bash cleanup.sh worker  (node01, 먼저)"
  echo "        bash cleanup.sh cp      (controlplane, 그다음)"
  exit 1
  ;;
esac
