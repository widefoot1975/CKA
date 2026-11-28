# p2 — Trace the iptables rules kube-proxy creates for a Service · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Verify that kube-proxy programs the node correctly. Work in Namespace `project-hamster`.
>
> 1. Create Pod `p2-pod` with image `nginx:1-alpine`.
> 2. Create ClusterIP Service `p2-service` exposing the Pod on port 3000 to target port 80.
> 3. Write the iptables rules on node `controlplane` that belong to `p2-service` into `/opt/course/p2/iptables.txt`.
> 4. Delete the Service and confirm those rules disappear.

**해석**

kube-proxy가 노드를 제대로 프로그래밍하는지 확인한다. Namespace `project-hamster` 에서 작업한다.

1. 이미지 `nginx:1-alpine` 으로 Pod `p2-pod` 를 만든다.
2. Pod를 포트 3000 → 대상 포트 80 으로 노출하는 ClusterIP Service `p2-service` 를 만든다.
3. 노드 `controlplane` 에서 `p2-service` 에 해당하는 iptables 규칙을 `/opt/course/p2/iptables.txt` 에 쓴다.
4. Service를 지우고 그 규칙이 사라지는지 확인한다.

## 모범 풀이

```bash
NS=project-hamster
kubectl -n $NS run p2-pod --image=nginx:1-alpine
kubectl -n $NS expose pod p2-pod --name=p2-service --port=3000 --target-port=80
kubectl -n $NS get svc,ep p2-service

sudo iptables-save | grep p2-service
sudo iptables-save | grep p2-service > /opt/course/p2/iptables.txt

kubectl -n $NS delete svc p2-service
sudo iptables-save | grep -c p2-service     # 0
```

kube-proxy(iptables 모드)는 규칙 주석에 `namespace/service:port` 를 넣으므로 서비스 이름으로 grep 하면 KUBE-SVC·KUBE-SEP·DNAT 규칙이 함께 잡힙니다.
nftables 모드 클러스터라면 `nft list ruleset | grep p2-service` 로 봅니다.

## 검증

```bash
wc -l /opt/course/p2/iptables.txt
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `iptables-save | grep <svc>` 로 KUBE-SVC/KUBE-SEP 체인을 확인. Service 삭제 시 kube-proxy가 규칙을 걷어 낸다.

## 참고 문서

- https://kubernetes.io/docs/reference/networking/virtual-ips/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 p3 →](../p3_change_service_cidr/question.md)
