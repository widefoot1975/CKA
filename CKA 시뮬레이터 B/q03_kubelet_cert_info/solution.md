# q03 — Read issuer and key usage of the kubelet certificates · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Node `node01` was joined with kubeadm and TLS bootstrapping. Inspect its kubelet certificates (`ssh node01` from `controlplane`).
>
> 1. For the kubelet client certificate (used to talk to the kube-apiserver), find the Issuer and the Extended Key Usage.
> 2. For the kubelet server certificate (used when the kube-apiserver connects to the kubelet), find the Issuer and the Extended Key Usage.
> 3. Write the four values to `/opt/course/3/certificate-info.txt` on `controlplane`.

**해석**

노드 `node01` 은 kubeadm과 TLS 부트스트래핑으로 join 되었다. 그 노드의 kubelet 인증서를 살펴본다(`controlplane` 에서 `ssh node01`).

1. kubelet 클라이언트 인증서(kube-apiserver로 나가는 연결용)의 Issuer와 Extended Key Usage를 찾는다.
2. kubelet 서버 인증서(kube-apiserver가 kubelet에 들어오는 연결용)의 Issuer와 Extended Key Usage를 찾는다.
3. 네 값을 `controlplane` 의 `/opt/course/3/certificate-info.txt` 에 쓴다.

## 모범 풀이

```bash
ssh node01
ls /var/lib/kubelet/pki/
C=/var/lib/kubelet/pki/kubelet-client-current.pem   # 클라이언트: 클러스터 CA 가 서명
S=/var/lib/kubelet/pki/kubelet.crt                  # 서버: 노드가 스스로 만든 자체 서명 CA
for f in $C $S; do
  openssl x509 -in $f -noout -issuer
  openssl x509 -in $f -noout -text | grep -A1 'Extended Key Usage'
done
exit
```

결과를 복사해 `controlplane` 에 씁니다.

```text
Issuer: CN = kubernetes
X509v3 Extended Key Usage: TLS Web Client Authentication
Issuer: CN = node01-ca@<숫자>
X509v3 Extended Key Usage: TLS Web Server Authentication
```

kubelet 설정에 `serverTLSBootstrap: true` 가 있으면 서버 인증서도 CSR로 발급되어 `kubelet-server-current.pem` 이 생기고 Issuer가 `kubernetes` 가 됩니다. 파일 목록부터 확인하세요.

## 검증

```bash
cat /opt/course/3/certificate-info.txt
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: kubelet 인증서는 `/var/lib/kubelet/pki/`. client-current = 클러스터 CA, kubelet.crt = 노드 자체 서명.

## 참고 문서

- https://kubernetes.io/docs/reference/access-authn-authz/kubelet-tls-bootstrapping/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q04 →](../q04_readiness_depends_on_service/question.md)
