# q09 — Call the Kubernetes API from inside a pod with its ServiceAccount

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 6 |
| Host | `controlplane` |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-swan` 에 ServiceAccount `secret-reader` 와 Secret 몇 개를 만들고, 그 SA에 모든 namespace의 Secret을 읽을 수 있는 ClusterRole `sim-a-secret-reader` 를 바인딩한다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q09_query_api_from_pod
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

ServiceAccount `secret-reader` exists in Namespace `project-swan`.

1. Create Pod `api-contact` (image `nginx:1-alpine`) in `project-swan` that runs as this ServiceAccount.
2. From inside the Pod, use `curl` against the Kubernetes API to list all Secrets.
3. Save the API response to `/opt/course/9/result.json` on `controlplane`.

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

[↑ 문항 목록](../README.md) · [← q08](../q08_upgrade_and_join_node/question.md) · [q10 →](../q10_rbac_create_only/question.md)
