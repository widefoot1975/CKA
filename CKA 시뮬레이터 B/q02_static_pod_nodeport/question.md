# q02 — Static pod on the control plane exposed through a NodePort

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 6 |
| Host | `controlplane` (root) |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

이전 실습의 static Pod manifest(`/etc/kubernetes/manifests/my-static-pod.yaml`)와 Service `static-pod-service` 를 지운다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q02_static_pod_nodeport
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Work on `controlplane`.

1. Create a static Pod `my-static-pod` in Namespace `default` on node `controlplane`: image `nginx:1-alpine`, requests `10m` CPU and `20Mi` memory.
2. Create a NodePort Service `static-pod-service` that exposes this Pod on port 80.
3. Check that the Service has exactly one endpoint and that `curl <controlplane InternalIP>:<nodePort>` returns the nginx page.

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

[↑ 문항 목록](../README.md) · [← q01](../q01_dns_fqdn_configmap/question.md) · [q03 →](../q03_kubelet_cert_info/question.md)
