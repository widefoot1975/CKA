# q14 — Collect basic facts about the cluster

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 5 |
| Host | `controlplane` (root) |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

답안 디렉터리 `/opt/course/14` 만 만든다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q14_cluster_information
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Answer the questions below in `/opt/course/14/cluster-info`, one line each as `<number>: <answer>`.

1. How many control plane nodes are there?
2. How many worker (non control plane) nodes are there?
3. What is the Service CIDR?
4. Which CNI plugin is configured, and where is its config file?
5. Which suffix do static Pods running on `controlplane` get?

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

[↑ 문항 목록](../README.md) · [← q13](../q13_multi_container_shared_volume/question.md) · [q15 →](../q15_cluster_event_logging/question.md)
