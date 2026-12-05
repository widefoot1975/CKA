# x02 — Create a PriorityClass one below the user maximum and apply it

| Item | Value |
|---|---|
| Exam | extra_practice |
| Domain | Workloads & Scheduling (15%) |
| Points | 5 |
| Host | `ssh k8s-c1` |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `k8s-c1` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/extra_practice/q02_priorityclass_one_below_user_max
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

사용자 정의 PriorityClass 두 개와, 클래스가 지정되지 않은 채 실행 중인 Deployment `prio/web-app` 을 만든다.

## Task

A user has already created some PriorityClasses in the cluster. The running Deployment
`web-app` in namespace `prio` must get a priority just below the highest of them.

1. Create a PriorityClass named `high-priority` whose value is exactly one less than the
   highest value among the user-defined PriorityClasses (not the built-in `system-*` ones).
2. Apply PriorityClass `high-priority` to the existing Deployment `web-app` in namespace
   `prio`, so that its Pods run with that priority.

## My attempt

```bash

```

## Record

<!-- One row per attempt. Score = points earned (0 … Points). -->

| Date | Time (min) | Score | Note |
|---|---|---|---|
|  |  |  |  |

---

Solution → **[solution.md](solution.md)**

[↑ 문항 목록](../README.md) · [← x01](../q01_argocd_helm_template_pinned_version/question.md)
