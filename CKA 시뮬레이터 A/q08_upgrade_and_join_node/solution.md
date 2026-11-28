# q08 — Bring an outdated node to the control plane version and join it · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Node `cka3962-node1` runs an older Kubernetes version and has not joined the cluster yet. You can reach it with `ssh cka3962-node1` from `cka3962`.
>
> 1. Upgrade the Kubernetes packages on the node to exactly the version the control plane runs.
> 2. Join the node to the cluster with kubeadm.

**해석**

노드 `cka3962-node1` 은 구버전 쿠버네티스가 깔려 있고 아직 클러스터에 조인되지 않았다. `cka3962` 에서 `ssh cka3962-node1` 로 접속할 수 있다.

1. 노드의 쿠버네티스 패키지를 컨트롤 플레인과 정확히 같은 버전으로 올린다.
2. kubeadm으로 노드를 클러스터에 조인한다.

## 모범 풀이

```bash
# 컨트롤 플레인에서 목표 버전 확인
kubectl get node            # 예: v1.34.1

ssh cka3962-node1
sudo -i
kubeadm version; kubelet --version; kubectl version --client
```

**아직 조인 전이므로 `kubeadm upgrade node` 는 쓸 수 없습니다**(읽을 kubelet.conf가 없음). 패키지만 올리면 됩니다.

```bash
apt-get update
apt-cache madison kubelet | grep 1.34.1            # 정확한 패키지 버전 문자열 확인
apt-mark unhold kubeadm kubelet kubectl
apt-get install -y kubeadm=1.34.1-1.1 kubelet=1.34.1-1.1 kubectl=1.34.1-1.1
apt-mark hold kubeadm kubelet kubectl
systemctl daemon-reload && systemctl restart kubelet
exit; exit
```

```bash
# 컨트롤 플레인에서 join 명령 생성
sudo kubeadm token create --print-join-command

# 노드에서 실행
ssh cka3962-node1
sudo kubeadm join <apiserver>:6443 --token <token> --discovery-token-ca-cert-hash sha256:<hash>
```

조인 전에는 kubelet이 설정 파일이 없어 재시작을 반복하는 것이 정상입니다.

## 검증

```bash
kubectl get node -o wide     # cka3962-node1 Ready, VERSION 이 컨트롤 플레인과 같음
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: 미조인 노드는 업그레이드 = 패키지 설치. join 토큰은 컨트롤 플레인에서 `kubeadm token create --print-join-command`.

## 참고 문서

- https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/upgrading-linux-nodes/
- https://kubernetes.io/docs/reference/setup-tools/kubeadm/kubeadm-join/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q09 →](../q09_query_api_from_pod/question.md)
