# q16 — Back up CoreDNS config and add a second cluster domain · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Change the cluster DNS configuration.
>
> 1. Save the current CoreDNS configuration as YAML to `/opt/course/16/coredns_backup.yaml` so it can be restored quickly.
> 2. Make `SERVICE.NAMESPACE.custom-domain` resolve exactly like `SERVICE.NAMESPACE.cluster.local`, in addition to it.
> 3. From a `busybox:1` Pod, both `nslookup kubernetes.default.svc.cluster.local` and `nslookup kubernetes.default.svc.custom-domain` must return an IP.

**해석**

클러스터 DNS 설정을 바꾼다.

1. 현재 CoreDNS 설정을 빠르게 복구할 수 있도록 YAML로 `/opt/course/16/coredns_backup.yaml` 에 저장한다.
2. `SERVICE.NAMESPACE.custom-domain` 이 `SERVICE.NAMESPACE.cluster.local` 과 똑같이, 그리고 그것과 함께 해석되게 한다.
3. `busybox:1` Pod에서 `nslookup kubernetes.default.svc.cluster.local` 과 `nslookup kubernetes.default.svc.custom-domain` 이 모두 IP를 돌려줘야 한다.

## 모범 풀이

```bash
kubectl -n kube-system get cm coredns -o yaml > /opt/course/16/coredns_backup.yaml
kubectl -n kube-system edit cm coredns
```

`kubernetes` 플러그인 줄에 도메인을 하나 더 적습니다.

```
    kubernetes custom-domain cluster.local in-addr.arpa ip6.arpa {
       pods insecure
       fallthrough in-addr.arpa ip6.arpa
       ttl 30
    }
```

```bash
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns
```

CoreDNS는 `reload` 플러그인이 있으면 잠시 뒤 스스로 다시 읽지만, 시험에서는 재시작으로 즉시 반영하는 편이 확실합니다.
백업 파일에는 `resourceVersion` 이 들어 있어 나중에 그대로 덮어쓰면 충돌할 수 있습니다. 복구는 `kubectl delete -f` 후 `kubectl create -f` 가 가장 확실하고, 이어서 CoreDNS를 재시작합니다.

## 검증

```bash
kubectl run bb --image=busybox:1 --restart=Never -it --rm -- sh -c \
  'nslookup kubernetes.default.svc.cluster.local; nslookup kubernetes.default.svc.custom-domain'
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: 추가 도메인은 별도 server 블록이 아니라 `kubernetes` 플러그인 인자에 나열한다. 백업은 `get cm -o yaml`.

## 참고 문서

- https://kubernetes.io/docs/tasks/administer-cluster/dns-custom-nameservers/
- https://coredns.io/plugins/kubernetes/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q17 →](../q17_crictl_container_info/question.md)
