# q12 — Deployment that places at most one pod per worker node · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work in Namespace `project-tiger`. setup.sh prints how many nodes can take Pods.
>
> 1. Create Deployment `deploy-important` with one replica more than there are nodes that can take Pods (setup.sh prints the number); the Deployment and its Pods carry the label `id=very-important`.
> 2. The Pod has two containers: `container1` (image `nginx:1-alpine`) and `container2` (image `google/pause`).
> 3. At most one Pod of this Deployment may run per worker node; use `topologyKey: kubernetes.io/hostname`. The one extra replica is expected to stay Pending.

**해석**

Namespace `project-tiger` 에서 작업한다. setup.sh 가 Pod를 받을 수 있는 노드 수를 알려 준다.

1. 레플리카가 Pod를 받을 수 있는 노드 수보다 하나 많은(setup.sh 가 출력하는 수) Deployment `deploy-important` 를 만들고, Deployment와 Pod 모두 라벨 `id=very-important` 를 가진다.
2. Pod에는 컨테이너 두 개가 있다: `container1`(이미지 `nginx:1-alpine`), `container2`(이미지 `google/pause`).
3. 워커 노드 하나에 이 Deployment의 Pod가 최대 하나만 실행되어야 하며 `topologyKey: kubernetes.io/hostname` 을 쓴다. 하나 더 많은 레플리카는 Pending으로 남는 것이 정상이다.

## 모범 풀이

```bash
kubectl -n project-tiger create deploy deploy-important --image=nginx:1-alpine --replicas=<노드 수 + 1> \
  --dry-run=client -o yaml > 12.yaml
```

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: deploy-important
  namespace: project-tiger
  labels:
    id: very-important
spec:
  replicas: 2               # 예: Pod 받는 노드가 node01 하나일 때. setup.sh 가 알려 준 수
  selector:
    matchLabels:
      id: very-important
  template:
    metadata:
      labels:
        id: very-important
    spec:
      affinity:
        podAntiAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
          - labelSelector:
              matchLabels:
                id: very-important
            topologyKey: kubernetes.io/hostname
      containers:
      - name: container1
        image: nginx:1-alpine
      - name: container2
        image: google/pause
```

`create deploy` 는 라벨을 `app=...` 로 만드므로 **selector·template·metadata 라벨을 모두 `id: very-important` 로 바꿔야 합니다.**
대안으로 `topologySpreadConstraints`(`maxSkew: 1`, `whenUnsatisfiable: DoNotSchedule`)도 같은 결과를 냅니다.

## 검증

```bash
kubectl -n project-tiger get deploy deploy-important   # READY <노드 수>/<레플리카>
kubectl -n project-tiger get pod -l id=very-important -o wide
kubectl -n project-tiger describe pod <Pending pod> | tail -3   # anti-affinity 때문에 스케줄 불가
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: "노드당 하나" = 자기 자신 라벨에 대한 required podAntiAffinity + hostname topologyKey. 2/3 Ready가 정답 상태다.

## 참고 문서

- https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#inter-pod-affinity-and-anti-affinity

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q13 →](../q13_gateway_httproute_migration/question.md)
