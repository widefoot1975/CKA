# q15 — Restrict a backend to two database ports with an egress policy

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Services & Networking (20%) |
| Points | 7 |
| Host | `controlplane` |
| Target time | 7 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-snake` 에 Pod 네 개를 만든다. `backend-0` 은 `curl` 이 있는 nginx이고, `db1-0`·`db2-0`·`vault-0` 은 각각 1111·2222·3333 포트에서 문자열을 응답한다. **NetworkPolicy를 실제로 적용하는 CNI여야** 차단이 확인된다. 정책을 만든 뒤에도 vault 접속이 되면 `kubectl -n kube-system get pod` 로 CNI가 Calico·Canal·Cilium 계열인지 확인한다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q15_networkpolicy_backend_egress
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

A compromised backend Pod was used to reach the whole cluster. In Namespace `project-snake`, the Pods `backend-*`, `db1-*`, `db2-*` and `vault-*` carry an `app` label matching their name prefix. The db and vault Pods answer plain HTTP on their port.

1. Create NetworkPolicy `np-backend` that selects the backend Pods by their `app` label.
2. Allow backend Pods outgoing traffic only to `db1` Pods on TCP 1111 and to `db2` Pods on TCP 2222.
3. Everything else from backend, for example to `vault` Pods on 3333, must be blocked. Test with `kubectl exec <pod> -- curl <podIP>:<port>`.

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

[↑ 문항 목록](../README.md) · [← q14](../q14_certificate_expiration/question.md) · [q16 →](../q16_coredns_custom_domain/question.md)
