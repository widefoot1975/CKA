# q07 — Record the etcd version and take a snapshot · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work on `controlplane`.
>
> 1. Run `etcd --version` and save its output to `/opt/course/7/etcd-version`.
> 2. Take an etcd snapshot and save it as `/opt/course/7/etcd-snapshot.db`.

**해석**

`controlplane` 에서 작업한다.

1. `etcd --version` 을 실행해 출력을 `/opt/course/7/etcd-version` 에 저장한다.
2. etcd 스냅샷을 떠서 `/opt/course/7/etcd-snapshot.db` 로 저장한다.

## 모범 풀이

etcd는 static Pod로 돌기 때문에 노드에 `etcd` 바이너리가 없을 수 있습니다. 컨테이너 안에서 실행합니다.

```bash
kubectl -n kube-system exec etcd-controlplane -- etcd --version > /opt/course/7/etcd-version

grep -E -- '--(listen-client-urls|cert-file|key-file|trusted-ca-file)' /etc/kubernetes/manifests/etcd.yaml
```

노드에 `etcdctl` 이 있으면 바로 저장합니다.

```bash
ETCDCTL_API=3 etcdctl --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key \
  snapshot save /opt/course/7/etcd-snapshot.db
```

없으면 etcd 컨테이너의 `etcdctl` 로 hostPath(`/var/lib/etcd`)에 저장한 뒤 옮깁니다.

```bash
kubectl -n kube-system exec etcd-controlplane -- etcdctl --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key snapshot save /var/lib/etcd/snap.db
mv /var/lib/etcd/snap.db /opt/course/7/etcd-snapshot.db
```

## 검증

```bash
cat /opt/course/7/etcd-version
ls -lh /opt/course/7/etcd-snapshot.db
etcdutl snapshot status /opt/course/7/etcd-snapshot.db -w table 2>/dev/null || true
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: etcdctl 인증서 세 개(cacert·cert·key)는 etcd.yaml 인자에서 그대로 가져온다. 노드에 바이너리가 없으면 컨테이너와 hostPath를 활용한다.

## 참고 문서

- https://kubernetes.io/docs/tasks/administer-cluster/configure-upgrade-etcd/#backing-up-an-etcd-cluster

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q08 →](../q08_controlplane_components/question.md)
