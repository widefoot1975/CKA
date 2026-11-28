# q15 — Restrict a backend to two database ports with an egress policy · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> A compromised backend Pod was used to reach the whole cluster. In Namespace `project-snake`, the Pods `backend-*`, `db1-*`, `db2-*` and `vault-*` carry an `app` label matching their name prefix. The db and vault Pods answer plain HTTP on their port.
>
> 1. Create NetworkPolicy `np-backend` that selects the backend Pods by their `app` label.
> 2. Allow backend Pods outgoing traffic only to `db1` Pods on TCP 1111 and to `db2` Pods on TCP 2222.
> 3. Everything else from backend, for example to `vault` Pods on 3333, must be blocked. Test with `kubectl exec <pod> -- curl <podIP>:<port>`.

**해석**

침입자가 해킹된 backend Pod 하나로 클러스터 전체에 접근했다. Namespace `project-snake` 의 `backend-*`, `db1-*`, `db2-*`, `vault-*` Pod는 이름 접두사와 같은 `app` 라벨을 가진다. db·vault Pod는 자기 포트에서 HTTP로 응답한다.

1. backend Pod를 `app` 라벨로 선택하는 NetworkPolicy `np-backend` 를 만든다.
2. backend Pod의 나가는 트래픽은 `db1` Pod의 TCP 1111, `db2` Pod의 TCP 2222 로만 허용한다.
3. backend에서 나가는 나머지 트래픽(예: `vault` Pod 3333)은 모두 막혀야 한다. `kubectl exec <pod> -- curl <podIP>:<port>` 로 테스트한다.

## 모범 풀이

```bash
kubectl -n project-snake get pod -L app -o wide     # 라벨과 IP 확인
```

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: np-backend
  namespace: project-snake
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes: ["Egress"]
  egress:
  - to:
    - podSelector:
        matchLabels:
          app: db1
    ports:
    - {protocol: TCP, port: 1111}
  - to:
    - podSelector:
        matchLabels:
          app: db2
    ports:
    - {protocol: TCP, port: 2222}
```

**규칙을 두 개로 나누는 것이 핵심입니다.** `to` 에 db1·db2를 함께 넣고 `ports` 에 1111·2222를 함께 넣으면 db1:2222, db2:1111 도 열립니다.
이 정책은 DNS(53)도 막습니다. 테스트는 IP로 하므로 문제없지만, 서비스 이름을 써야 하는 문제라면 kube-dns 53/UDP·TCP 규칙을 추가해야 합니다.

## 검증

```bash
NS=project-snake
kubectl -n $NS exec backend-0 -- curl -s -m2 <db1 IP>:1111     # 응답
kubectl -n $NS exec backend-0 -- curl -s -m2 <db2 IP>:2222     # 응답
kubectl -n $NS exec backend-0 -- curl -s -m2 <vault IP>:3333   # 타임아웃
kubectl -n $NS describe netpol np-backend
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: egress 규칙 하나 안의 to·ports는 곱집합이 된다. 대상마다 포트가 다르면 규칙을 나눈다.

## 참고 문서

- https://kubernetes.io/docs/concepts/services-networking/network-policies/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q16 →](../q16_coredns_custom_domain/question.md)
