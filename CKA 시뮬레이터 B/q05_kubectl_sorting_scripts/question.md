# q05 — Scripts that list pods sorted by age and by UID

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Troubleshooting (30%) |
| Points | 3 |
| Host | `controlplane` |
| Target time | 4 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

답안 디렉터리 `/opt/course/5` 만 만든다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q05_kubectl_sorting_scripts
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Create two shell scripts that call `kubectl`.

1. `/opt/course/5/find_pods.sh` lists all Pods in all Namespaces sorted by creation time (`metadata.creationTimestamp`).
2. `/opt/course/5/find_pods_uid.sh` lists all Pods in all Namespaces sorted by `metadata.uid`.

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

[↑ 문항 목록](../README.md) · [← q04](../q04_readiness_depends_on_service/question.md) · [q06 →](../q06_fix_kubelet_service/question.md)
