# q13 — Three containers sharing an emptyDir volume

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Workloads & Scheduling (15%) |
| Points | 6 |
| Host | `controlplane` |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

이전 실습의 Pod `multi-container-playground` 만 지운다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q13_multi_container_shared_volume
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Create Pod `multi-container-playground` in Namespace `default` with one non-persistent volume mounted into every container.

1. Container `c1` (image `nginx:1-alpine`) has the name of its node in env var `MY_NODE_NAME`.
2. Container `c2` (image `busybox:1`) appends the output of `date` to `date.log` in the shared volume every second.
3. Container `c3` (image `busybox:1`) streams `date.log` from the shared volume to stdout (for example `tail -f`).
4. Check the logs of `c3` to confirm it works.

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

[↑ 문항 목록](../README.md) · [← q12](../q12_pod_on_controlplane_only/question.md) · [q14 →](../q14_cluster_information/question.md)
