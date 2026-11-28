# q15 — Capture events caused by killing kube-proxy

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Troubleshooting (30%) |
| Points | 6 |
| Host | `controlplane` → `ssh node01` (root) |
| Target time | 8 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

답안 디렉터리 `/opt/course/15` 를 만들고 kube-proxy Pod 위치를 보여 준다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q15_cluster_event_logging
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Work from `controlplane`; answer files go to `/opt/course/15` on `controlplane`.

1. Write a `kubectl` command to `/opt/course/15/cluster_events.sh` that shows the latest events of the whole cluster ordered by `metadata.creationTimestamp`.
2. Delete the kube-proxy Pod running on `node01` and save the events this caused to `/opt/course/15/pod_kill.log`.
3. On `node01`, kill the containerd container of the (new) kube-proxy Pod and save the events this caused to `/opt/course/15/container_kill.log`.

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

[↑ 문항 목록](../README.md) · [← q14](../q14_cluster_information/question.md) · [q16 →](../q16_namespaced_resources_roles/question.md)
