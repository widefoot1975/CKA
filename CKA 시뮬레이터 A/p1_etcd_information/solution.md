# p1 — Collect etcd TLS settings from its static pod · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Gather facts about the etcd instance running on `controlplane` and write them to `/opt/course/p1/etcd-info.txt`.
>
> 1. The location of the etcd server private key.
> 2. The expiry date of the etcd server certificate.
> 3. Whether client certificate authentication is enabled.

**해석**

`controlplane` 에서 동작하는 etcd의 정보를 모아 `/opt/course/p1/etcd-info.txt` 에 쓴다.

1. etcd 서버 개인 키의 위치.
2. etcd 서버 인증서의 만료일.
3. 클라이언트 인증서 인증이 켜져 있는지 여부.

## 모범 풀이

```bash
sudo -i
kubectl -n kube-system get pod | grep etcd          # static pod → 매니페스트가 원본
grep -E -- '--(key-file|cert-file|client-cert-auth)' /etc/kubernetes/manifests/etcd.yaml
openssl x509 -in /etc/kubernetes/pki/etcd/server.crt -noout -enddate
```

```text
Server private key location: /etc/kubernetes/pki/etcd/server.key
Server certificate expiration date: <openssl notAfter 값>
Is client certificate authentication enabled: yes
```

`--key-file`(서버 키)과 `--peer-key-file`(피어 키)을 혼동하지 않습니다. `--client-cert-auth=true` 이면 yes.

## 검증

```bash
cat /opt/course/p1/etcd-info.txt
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: etcd 설정은 `/etc/kubernetes/manifests/etcd.yaml` 의 인자에서 바로 읽는다.

## 참고 문서

- https://kubernetes.io/docs/tasks/administer-cluster/configure-upgrade-etcd/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 p2 →](../p2_kube_proxy_iptables/question.md)
