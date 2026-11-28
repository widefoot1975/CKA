# q12 — Pin a pod to control plane nodes without new labels

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Workloads & Scheduling (15%) |
| Points | 4 |
| Host | `controlplane` |
| Target time | 4 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

이전 실습의 Pod `pod1` 을 지우고 노드 라벨과 taint를 보여 준다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q12_pod_on_controlplane_only
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Work in Namespace `default`.

1. Create Pod `pod1` (image `httpd:2-alpine`) whose container is named `pod1-container`.
2. The Pod may only be scheduled on control plane nodes. Do not add labels to any node.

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

[↑ 문항 목록](../README.md) · [← q11](../q11_secret_volume_env/question.md) · [q13 →](../q13_multi_container_shared_volume/question.md)
