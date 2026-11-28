# q12 — Pin a pod to control plane nodes without new labels · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work in Namespace `default`.
>
> 1. Create Pod `pod1` (image `httpd:2-alpine`) whose container is named `pod1-container`.
> 2. The Pod may only be scheduled on control plane nodes. Do not add labels to any node.

**해석**

Namespace `default` 에서 작업한다.

1. 컨테이너 이름이 `pod1-container` 인 Pod `pod1`(이미지 `httpd:2-alpine`)를 만든다.
2. Pod는 컨트롤 플레인 노드에만 스케줄되어야 한다. 어떤 노드에도 라벨을 새로 붙이지 않는다.

## 모범 풀이

```bash
kubectl get node controlplane --show-labels | tr ',' '\n' | grep node-role
kubectl describe node controlplane | grep Taints
kubectl run pod1 --image=httpd:2-alpine --dry-run=client -o yaml > 12.yaml
```

```yaml
spec:
  nodeSelector:
    node-role.kubernetes.io/control-plane: ""
  tolerations:
  - key: node-role.kubernetes.io/control-plane
    effect: NoSchedule
  containers:
  - name: pod1-container
    image: httpd:2-alpine
```

kubeadm은 컨트롤 플레인에 `node-role.kubernetes.io/control-plane` 라벨을 이미 붙여 두므로 새 라벨이 필요 없습니다.
toleration만 주면 워커에도 갈 수 있고, nodeSelector만 주면 taint 때문에 Pending이 됩니다. **둘 다 필요합니다.**

## 검증

```bash
kubectl get pod pod1 -o wide      # NODE controlplane
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: "여기에만" = nodeSelector/affinity, "여기도 허용" = toleration. 컨트롤 플레인 전용이면 둘 다.

## 참고 문서

- https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q13 →](../q13_multi_container_shared_volume/question.md)
