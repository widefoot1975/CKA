# q07 — Scripts that report node and pod resource usage

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Troubleshooting (30%) |
| Points | 4 |
| Host | `ssh k8s-c1` |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `k8s-c1` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`/opt/course/7` 디렉터리를 만들고 metrics-server가 응답하는지 확인한다. `kubectl top` 이 실패하면 metrics-server부터 설치해야 한다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q07_resource_usage_scripts
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

metrics-server is already running in the cluster. Create two shell scripts that call `kubectl`.

1. `/opt/course/7/node.sh` prints the resource usage of the nodes.
2. `/opt/course/7/pod.sh` prints the resource usage of Pods including their individual containers.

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

[↑ 문항 목록](../README.md) · [← q06](../q06_pv_pvc_deployment/question.md) · [q08 →](../q08_upgrade_and_join_node/question.md)
