# q14 — Check API server certificate expiry and prepare its renewal · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Inspect the cluster certificates on the control plane node.
>
> 1. Using openssl (or cfssl), find the expiry date of the kube-apiserver serving certificate and write it to `/opt/course/14/expiration`.
> 2. Confirm the same date with the kubeadm command that lists certificate expirations.
> 3. Write the kubeadm command that renews only the kube-apiserver certificate to `/opt/course/14/kubeadm-renew-certs.sh`.

**해석**

컨트롤 플레인 노드에서 클러스터 인증서를 점검한다.

1. openssl(또는 cfssl)로 kube-apiserver 서버 인증서의 만료일을 확인해 `/opt/course/14/expiration` 에 쓴다.
2. 인증서 만료일을 나열하는 kubeadm 명령으로 같은 날짜인지 확인한다.
3. kube-apiserver 인증서만 갱신하는 kubeadm 명령을 `/opt/course/14/kubeadm-renew-certs.sh` 에 쓴다.

## 모범 풀이

```bash
sudo -i
openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -enddate
# notAfter=Oct 29 14:19:27 2026 GMT   ← 날짜 부분을 그대로 기록
openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -enddate | cut -d= -f2 > /opt/course/14/expiration

kubeadm certs check-expiration | grep -w apiserver

echo 'kubeadm certs renew apiserver' > /opt/course/14/kubeadm-renew-certs.sh
```

`apiserver-etcd-client`, `apiserver-kubelet-client` 와 혼동하지 않도록 서버 인증서는 `apiserver.crt` 임을 기억합니다.
실제로 갱신했다면 static pod인 kube-apiserver를 재시작해야 새 인증서가 로드됩니다.

## 검증

```bash
cat /opt/course/14/expiration /opt/course/14/kubeadm-renew-certs.sh
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `openssl x509 -noout -enddate`, `kubeadm certs check-expiration`, `kubeadm certs renew <name>` 세 개를 한 세트로 외운다.

## 참고 문서

- https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/kubeadm-certs/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q15 →](../q15_networkpolicy_backend_egress/question.md)
