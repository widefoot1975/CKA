# q09 — Stop the scheduler and place a pod by hand

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Workloads & Scheduling (15%) |
| Points | 7 |
| Host | `controlplane` (root) |
| Target time | 7 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

이전 실습에서 scheduler manifest를 옮겨 둔 채였다면 제자리(`/etc/kubernetes/manifests/`)로 돌리고, Pod `manual-schedule`·`manual-schedule2` 를 지운다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q09_manual_scheduling
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Work on `controlplane`.

1. Stop kube-scheduler in a way that lets you start it again later.
2. Create Pod `manual-schedule` (image `httpd:2-alpine`) and confirm it stays unscheduled.
3. Act as the scheduler: assign the Pod to node `controlplane` and make sure it runs.
4. Start kube-scheduler again and prove it works by creating Pod `manual-schedule2` (image `httpd:2-alpine`) that gets scheduled and runs.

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

[↑ 문항 목록](../README.md) · [← q08](../q08_controlplane_components/question.md) · [q10 →](../q10_storageclass_retain_job/question.md)
