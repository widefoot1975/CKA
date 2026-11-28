#!/usr/bin/env bash
# q06 — Bring a stopped kubelet back on the control plane · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
BK=/root/sb06-backup
kubectl delete pod success --ignore-not-found

DROP=$(systemctl show kubelet -p DropInPaths --value | tr ' ' '\n' | grep 10-kubeadm.conf | head -1)
[ -n "$DROP" ] || DROP=$(systemctl show kubelet -p FragmentPath --value)
REAL=$(command -v kubelet)
[ -e /usr/local/bin/kubelet ] && { echo "/usr/local/bin/kubelet 이 이미 있어 이 고장을 만들 수 없습니다"; exit 1; }

if [ ! -d "$BK" ]; then
  mkdir -p "$BK"
  cp -a "$DROP" "$BK/unit"
  echo "$DROP" > "$BK/path"
fi
sed -i "s#^ExecStart=$REAL#ExecStart=/usr/local/bin/kubelet#" "$DROP"
systemctl daemon-reload
systemctl stop kubelet

# 시작 상태 확인
systemctl is-active kubelet || true
grep -n '^ExecStart=' "$DROP"
echo "1분쯤 뒤 kubectl get node 에서 controlplane 이 NotReady 가 됩니다"
