# q08 — Bring an outdated node to the control plane version and join it

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 8 |
| Host | `controlplane` → `ssh node01` (root) |
| Target time | 8 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 두 노드에서 차례로 root로 실행한다. 여러 번 실행해도 안전하다.

이미 join 된 워커 하나를 빼서 "버전이 낮고 아직 join 안 한 노드"를 만든다. `controlplane` 에서 노드를 drain 하고 Node 오브젝트를 지운 뒤, 워커에서 `kubeadm reset` 하고 kubelet·kubectl을 저장소에 있는 바로 아래 버전으로 내린다. 저장소에 더 낮은 버전이 없으면 버전은 그대로 두고 join 연습만 된다. 워커 이름이 `node01` 이 아니면 두 단계 모두 `NODE=<이름>` 을 앞에 붙이고, 문제의 `node01` 도 그 이름으로 읽는다. 원래 노드 라벨은 `controlplane` 의 `/root/sa08-node-labels` 에 보관한다. `node01` 에는 스크립트가 없으므로 아래 "내려받기" 명령으로 받아서 실행한다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q08_upgrade_and_join_node
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh prepare    # controlplane 에서 — 라벨 보관, drain, Node 삭제
bash setup.sh fail       # node01 에서 — yes 를 입력하면 reset 하고 kubelet·kubectl 을 낮춘다
bash cleanup.sh worker   # node01 에서 — 실습 후, 패키지를 kubeadm 버전으로 맞춘다 (먼저)
bash cleanup.sh cp       # controlplane 에서 — 그다음, 라벨 원복 (join 전이면 join 명령을 만들어 준다)
```

## Task

Node `node01` runs an older Kubernetes version and has not joined the cluster yet. You can reach it with `ssh node01` from `controlplane`.

1. Upgrade the Kubernetes packages on the node to exactly the version the control plane runs.
2. Join the node to the cluster with kubeadm.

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

[↑ 문항 목록](../README.md) · [← q07](../q07_resource_usage_scripts/question.md) · [q09 →](../q09_query_api_from_pod/question.md)
