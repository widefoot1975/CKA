# q11 — DaemonSet that also runs on control plane nodes · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work in Namespace `project-tiger`.
>
> 1. Create DaemonSet `ds-important` (image `httpd:2-alpine`) with labels `id=ds-important` and `uuid=18426a0b-5f59-4e10-923f-c0e078e82462`.
> 2. Each Pod requests `10m` CPU and `10Mi` memory.
> 3. Pods must run on every node, control plane nodes included.

**해석**

Namespace `project-tiger` 에서 작업한다.

1. 라벨 `id=ds-important`, `uuid=18426a0b-5f59-4e10-923f-c0e078e82462` 를 가진 DaemonSet `ds-important`(이미지 `httpd:2-alpine`)를 만든다.
2. 각 Pod는 CPU `10m`, 메모리 `10Mi` 를 요청한다.
3. 컨트롤 플레인을 포함한 모든 노드에서 Pod가 실행되어야 한다.

## 모범 풀이

`kubectl create daemonset` 은 없으므로 Deployment yaml을 뽑아 고칩니다.

```bash
kubectl -n project-tiger create deploy ds-important --image=httpd:2-alpine --dry-run=client -o yaml > 11.yaml
kubectl describe node | grep -i taints          # 컨트롤 플레인 taint 키 확인
```

```yaml
apiVersion: apps/v1
kind: DaemonSet                 # Deployment → DaemonSet, replicas·strategy 삭제
metadata:
  name: ds-important
  namespace: project-tiger
  labels:
    id: ds-important
    uuid: 18426a0b-5f59-4e10-923f-c0e078e82462
spec:
  selector:
    matchLabels:
      id: ds-important
      uuid: 18426a0b-5f59-4e10-923f-c0e078e82462
  template:
    metadata:
      labels:
        id: ds-important
        uuid: 18426a0b-5f59-4e10-923f-c0e078e82462
    spec:
      tolerations:
      - key: node-role.kubernetes.io/control-plane
        effect: NoSchedule
      containers:
      - name: ds-important
        image: httpd:2-alpine
        resources:
          requests:
            cpu: 10m
            memory: 10Mi
```

## 검증

```bash
kubectl -n project-tiger get ds ds-important        # DESIRED = 노드 수
kubectl -n project-tiger get pod -l id=ds-important -o wide
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: DaemonSet은 기본적으로 컨트롤 플레인 taint를 견디지 못한다. toleration 키는 `describe node` 에서 그대로 복사한다.

## 참고 문서

- https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/
- https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q12 →](../q12_deployment_one_per_node/question.md)
