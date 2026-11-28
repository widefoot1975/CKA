# q01 — Fill a ConfigMap with correct cluster DNS names · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Deployment `controller` in Namespace `lima-control` reads four DNS names from its ConfigMap and only becomes Ready when all of them resolve.
>
> 1. Set `DNS_1` to the FQDN of Service `kubernetes` in Namespace `default`.
> 2. Set `DNS_2` to the FQDN of the headless Service `department` in Namespace `lima-workload`.
> 3. Set `DNS_3` to an FQDN for Pod `section100` in `lima-workload` that keeps working when the Pod IP changes.
> 4. Set `DNS_4` to the FQDN of a Pod with IP `1.2.3.4` in Namespace `kube-system`.
> 5. Make sure the Deployment picks up the new values and its Pods become Ready. `nslookup` is available in the controller Pods.

**해석**

Namespace `lima-control` 의 Deployment `controller` 는 ConfigMap에서 DNS 이름 네 개를 읽고, 모두 해석될 때만 Ready가 된다.

1. `DNS_1` 에 Namespace `default` 의 Service `kubernetes` FQDN을 넣는다.
2. `DNS_2` 에 Namespace `lima-workload` 의 헤드리스 Service `department` FQDN을 넣는다.
3. `DNS_3` 에 `lima-workload` 의 Pod `section100` 을 가리키되 Pod IP가 바뀌어도 동작하는 FQDN을 넣는다.
4. `DNS_4` 에 Namespace `kube-system` 의 IP `1.2.3.4` Pod FQDN을 넣는다.
5. Deployment가 새 값을 읽어 Pod가 Ready가 되게 한다. controller Pod 안에서 `nslookup` 을 쓸 수 있다.

## 모범 풀이

```bash
kubectl -n lima-control get deploy controller -o yaml | grep -A3 -i configmap   # 어떤 ConfigMap 을 쓰는지
kubectl -n lima-workload get svc,pod -o wide
kubectl -n lima-workload get pod section100 -o jsonpath='{.spec.hostname} {.spec.subdomain}{"\n"}'
```

| 키 | 값 | 이유 |
|---|---|---|
| DNS_1 | `kubernetes.default.svc.cluster.local` | 일반 Service = `<svc>.<ns>.svc.cluster.local` |
| DNS_2 | `department.lima-workload.svc.cluster.local` | 헤드리스도 같은 형식, 대신 Pod IP 여러 개가 돌아온다 |
| DNS_3 | `section100.section.lima-workload.svc.cluster.local` | Pod에 `hostname`·`subdomain` 이 있고 같은 이름의 헤드리스 Service가 있을 때 `<hostname>.<subdomain>.<ns>.svc...` |
| DNS_4 | `1-2-3-4.kube-system.pod.cluster.local` | Pod A 레코드 = IP의 점을 `-` 로 바꾼 `<ip>.<ns>.pod.cluster.local` |

```bash
kubectl -n lima-control edit cm control-config
kubectl -n lima-control rollout restart deploy controller     # env 로 읽은 값은 재시작해야 바뀐다
kubectl -n lima-control rollout status deploy controller
```

FQDN을 요구하므로 `kubernetes.default` 같은 짧은 이름은 동작하더라도 정답이 아닙니다.
DNS_3을 Pod IP 기반(`10-x-x-x.lima-workload.pod...`)으로 쓰면 "IP가 바뀌어도" 조건을 어깁니다.

## 검증

```bash
P=$(kubectl -n lima-control get pod -l app=controller -o name | head -1)
for k in 1 2 3 4; do kubectl -n lima-control exec $P -- sh -c "nslookup \$DNS_$k >/dev/null && echo DNS_$k ok"; done
kubectl -n lima-control get pod      # 모두 READY 1/1
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: Service `<svc>.<ns>.svc.cluster.local`, hostname+subdomain Pod `<host>.<sub>.<ns>.svc.cluster.local`, IP 기반 Pod `a-b-c-d.<ns>.pod.cluster.local`. ConfigMap을 env로 읽으면 재시작이 필요하다.

## 참고 문서

- https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q02 →](../q02_static_pod_nodeport/question.md)
