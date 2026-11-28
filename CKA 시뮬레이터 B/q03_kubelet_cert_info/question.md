# q03 — Read issuer and key usage of the kubelet certificates

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 5 |
| Host | `controlplane` → `ssh node01` (root) |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

답안 디렉터리 `/opt/course/3` 만 만든다. `node01` 의 인증서는 건드리지 않는다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q03_kubelet_cert_info
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Node `node01` was joined with kubeadm and TLS bootstrapping. Inspect its kubelet certificates (`ssh node01` from `controlplane`).

1. For the kubelet client certificate (used to talk to the kube-apiserver), find the Issuer and the Extended Key Usage.
2. For the kubelet server certificate (used when the kube-apiserver connects to the kubelet), find the Issuer and the Extended Key Usage.
3. Write the four values to `/opt/course/3/certificate-info.txt` on `controlplane`.

## My attempt

```bash

```

## Record

<!-- One row per attempt. Score = points earned (0 … Points). The first row is the mock exam itself; later rows are reviews. -->

| Date | Time (min) | Score | Note |
|---|---|---|---|
|  |  |  |  |

---

Solution → **[solution.md](solution.md)**

[↑ 문항 목록](../README.md) · [← q02](../q02_static_pod_nodeport/question.md) · [q04 →](../q04_readiness_depends_on_service/question.md)
