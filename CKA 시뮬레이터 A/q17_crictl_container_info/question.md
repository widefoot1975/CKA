# q17 — Inspect a pod's container on the node with crictl

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Troubleshooting (30%) |
| Points | 5 |
| Host | `controlplane` → `ssh <node running the pod>` |
| Target time | 7 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-tiger` 를 만들고(있으면 그대로) 이전 실습의 Pod `tigers-reunite` 만 지운다. 답안 파일은 `controlplane` 의 `/opt/course/17` 에 쓴다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q17_crictl_container_info
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Worker nodes are reachable from `controlplane` via `ssh <node name>`.

1. In Namespace `project-tiger`, create Pod `tigers-reunite` (image `httpd:2-alpine`) with labels `pod=container` and `container=pod`.
2. Find the node the Pod is scheduled on, log in to it and locate the Pod's container with `crictl`.
3. Write the container ID and its `info.runtimeType` to `/opt/course/17/pod-container.txt` on `controlplane`.
4. Write the container's logs to `/opt/course/17/pod-container.log` on `controlplane`.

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

[↑ 문항 목록](../README.md) · [← q16](../q16_coredns_custom_domain/question.md) · [p1 →](../p1_etcd_information/question.md)
