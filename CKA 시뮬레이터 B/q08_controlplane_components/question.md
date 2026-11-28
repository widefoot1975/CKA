# q08 — Find out how each control plane component is run

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 5 |
| Host | `controlplane` |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 두 노드에서 차례로 root로 실행한다. 여러 번 실행해도 안전하다.

답안 디렉터리 `/opt/course/8` 만 만든다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q08_controlplane_components
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Investigate node `controlplane` and write your findings to `/opt/course/8/controlplane-components.txt`, one line per item, as `<component>: <TYPE>` (for DNS: `dns: <TYPE> <NAME>`). `<TYPE>` is one of `not-installed`, `process`, `static-pod`, `pod`.

1. How are `kubelet`, `kube-apiserver`, `kube-scheduler`, `kube-controller-manager` and `etcd` run?
2. Which DNS application does the cluster use, and how is it run?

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

[↑ 문항 목록](../README.md) · [← q07](../q07_etcd_version_snapshot/question.md) · [q09 →](../q09_manual_scheduling/question.md)
