# q11 — DaemonSet that also runs on control plane nodes

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Workloads & Scheduling (15%) |
| Points | 6 |
| Host | `controlplane` |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-tiger` 를 만들고(있으면 그대로) 이전 실습의 DaemonSet `ds-important` 만 지운다. 이 namespace는 q12·q17 도 쓴다. 노드 taint를 함께 출력하니 컨트롤 플레인 taint 키를 확인한다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q11_daemonset_all_nodes
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Work in Namespace `project-tiger`.

1. Create DaemonSet `ds-important` (image `httpd:2-alpine`) with labels `id=ds-important` and `uuid=18426a0b-5f59-4e10-923f-c0e078e82462`.
2. Each Pod requests `10m` CPU and `10Mi` memory.
3. Pods must run on every node, control plane nodes included.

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

[↑ 문항 목록](../README.md) · [← q10](../q10_rbac_create_only/question.md) · [q12 →](../q12_deployment_one_per_node/question.md)
