#!/usr/bin/env bash
# q08 — Bring an outdated node to the control plane version and join it · 사전 환경 설정
# 실행: bash setup.sh   (cp01 → worker03 순서로 root 로, 인자 없이 실행하면 사용법)
set -euo pipefail

export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
NODE=${NODE:-worker03}
LABELS=/root/sa08-node-labels
[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }

case "${1:-}" in
prepare)
  if ! kubectl get node "$NODE" >/dev/null 2>&1; then
    [ -f "$LABELS" ] && { echo "$NODE 는 이미 빠져 있습니다. 다음: $NODE 에서 sudo bash setup.sh fail"; exit 0; }
    echo "노드 $NODE 가 없습니다. NODE=<이름> 으로 지정하세요"; kubectl get nodes; exit 1
  fi
  if kubectl get node "$NODE" -o jsonpath='{.metadata.labels}' | grep -q 'node-role.kubernetes.io/control-plane'; then
    echo "$NODE 는 컨트롤 플레인입니다. 워커를 지정하세요"; exit 1
  fi
  kubectl get node "$NODE" -o go-template='{{range $k,$v := .metadata.labels}}{{$k}}={{$v}}{{"\n"}}{{end}}' \
    | grep -Ev '^(kubernetes\.io/|beta\.kubernetes\.io/|node\.kubernetes\.io/)' > "$LABELS" || true
  kubectl drain "$NODE" --ignore-daemonsets --delete-emptydir-data --force --timeout=180s
  kubectl delete node "$NODE"
  kubectl get nodes
  echo "다음: $NODE 에서 sudo bash setup.sh fail"
  ;;
fail)
  [ -f /etc/kubernetes/manifests/kube-apiserver.yaml ] && { echo "컨트롤 플레인입니다. 워커에서 실행하세요"; exit 1; }
  if [ -f /etc/kubernetes/kubelet.conf ]; then
    read -r -p "$(hostname) 를 kubeadm reset 합니다. cp01 에서 prepare 를 먼저 했나요? 계속하려면 yes: " ans
    [ "$ans" = yes ] || { echo "취소했습니다"; exit 1; }
    kubeadm reset -f
    rm -rf /etc/cni/net.d/* "$HOME/.kube"
  fi

  # kubelet·kubectl 을 저장소에 있는 바로 아래 버전으로 내린다 (kubeadm 은 그대로)
  CUR=$(kubeadm version -o short | sed 's/^v//')
  apt-get update -qq
  OLD=""
  for v in $(apt-cache madison kubelet | awk '{print $3}' | sort -V); do
    case "$v" in "$CUR"-*) break ;; esac
    OLD=$v
  done
  if [ -n "$OLD" ]; then
    apt-mark unhold kubelet kubectl >/dev/null
    apt-get install -y -qq --allow-downgrades "kubelet=$OLD" "kubectl=$OLD"
    apt-mark hold kubelet kubectl >/dev/null
    systemctl daemon-reload
    systemctl restart kubelet || true
  else
    echo "주의: 저장소에 $CUR 보다 낮은 kubelet 이 없습니다. 버전은 그대로 두고 join 만 연습합니다"
  fi

  echo "== $(hostname) 시작 상태 =="
  kubeadm version -o short
  kubelet --version
  kubectl version --client 2>/dev/null | head -1
  ls /etc/kubernetes/kubelet.conf 2>/dev/null || echo "kubelet.conf 없음 (아직 join 안 됨)"
  ;;
*)
  echo "사용법: sudo bash setup.sh prepare   (cp01)"
  echo "        sudo bash setup.sh fail      (worker03)"
  exit 1
  ;;
esac
