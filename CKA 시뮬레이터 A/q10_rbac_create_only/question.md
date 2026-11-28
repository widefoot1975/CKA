# q10 — ServiceAccount allowed only to create Secrets and ConfigMaps

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 5 |
| Host | `controlplane` |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-hamster` 를 만들고(있으면 그대로) 이전 실습의 `processor` SA·Role·RoleBinding만 지운다. 이 namespace는 Preview p2 도 쓰므로 namespace 자체는 지우지 않는다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q10_rbac_create_only
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Work in Namespace `project-hamster`.

1. Create ServiceAccount `processor`.
2. Create a Role `processor` that allows only the `create` verb on Secrets and ConfigMaps.
3. Create a RoleBinding `processor` that grants the Role to the ServiceAccount.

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

[↑ 문항 목록](../README.md) · [← q09](../q09_query_api_from_pod/question.md) · [q11 →](../q11_daemonset_all_nodes/question.md)
