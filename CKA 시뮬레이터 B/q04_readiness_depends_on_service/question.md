# q04 — Readiness probe that waits for another Service

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Workloads & Scheduling (15%) |
| Points | 6 |
| Host | `controlplane` |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `default` 에 selector가 `id=cross-server-ready` 인 Service `service-am-i-ready` 를 만들고, 이전 실습의 Pod 두 개를 지운다. 처음에는 엔드포인트가 없다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q04_readiness_depends_on_service
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Work in Namespace `default`. A Service `service-am-i-ready` already exists but has no endpoints yet.

1. Create Pod `ready-if-service-ready` (image `nginx:1-alpine`) with a liveness probe that runs the command `true`.
2. Give it a readiness probe that succeeds only when `http://service-am-i-ready:80` answers, for example with `wget -T2 -O- http://service-am-i-ready:80`. Confirm the Pod is not Ready.
3. Create Pod `am-i-ready` (image `nginx:1-alpine`) with label `id=cross-server-ready` so that it becomes the endpoint of the Service.
4. Confirm that `ready-if-service-ready` turns Ready.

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

[↑ 문항 목록](../README.md) · [← q03](../q03_kubelet_cert_info/question.md) · [q05 →](../q05_kubectl_sorting_scripts/question.md)
