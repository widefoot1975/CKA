# q08 — Find out how each control plane component is run · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Investigate node `controlplane` and write your findings to `/opt/course/8/controlplane-components.txt`, one line per item, as `<component>: <TYPE>` (for DNS: `dns: <TYPE> <NAME>`). `<TYPE>` is one of `not-installed`, `process`, `static-pod`, `pod`.
>
> 1. How are `kubelet`, `kube-apiserver`, `kube-scheduler`, `kube-controller-manager` and `etcd` run?
> 2. Which DNS application does the cluster use, and how is it run?

**해석**

노드 `controlplane` 을 조사해 결과를 `/opt/course/8/controlplane-components.txt` 에 한 줄씩 `<컴포넌트>: <TYPE>` 형식으로 쓴다(DNS는 `dns: <TYPE> <이름>`). `<TYPE>` 은 `not-installed`, `process`, `static-pod`, `pod` 중 하나다.

1. `kubelet`, `kube-apiserver`, `kube-scheduler`, `kube-controller-manager`, `etcd` 는 각각 어떤 방식으로 실행되는가?
2. 클러스터가 쓰는 DNS 애플리케이션은 무엇이고 어떤 방식으로 실행되는가?

## 모범 풀이

```bash
systemctl status kubelet | head -3               # systemd 서비스 → process
ls /etc/kubernetes/manifests/                    # 여기 있는 것 → static-pod
kubectl -n kube-system get pod -o wide
kubectl -n kube-system get deploy,ds             # Deployment 로 도는 것 → pod
```

```text
kubelet: process
kube-apiserver: static-pod
kube-scheduler: static-pod
kube-controller-manager: static-pod
etcd: static-pod
dns: pod coredns
```

미러 Pod는 이름 끝에 노드명이 붙고 `ownerReferences` 의 kind가 `Node` 입니다. CoreDNS는 Deployment가 만든 일반 Pod라 `pod` 입니다.

## 검증

```bash
cat /opt/course/8/controlplane-components.txt
kubectl -n kube-system get pod kube-apiserver-controlplane -o jsonpath='{.metadata.ownerReferences[0].kind}'; echo   # Node
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: manifests 디렉터리 = static Pod, systemd = process, Deployment/DaemonSet = pod.

## 참고 문서

- https://kubernetes.io/docs/concepts/overview/components/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q09 →](../q09_manual_scheduling/question.md)
