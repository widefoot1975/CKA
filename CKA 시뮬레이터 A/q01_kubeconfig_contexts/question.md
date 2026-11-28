# q01 — Extract information from a kubeconfig file

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 4 |
| Host | `controlplane` |
| Target time | 4 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`/opt/course/1/kubeconfig` 에 context 세 개(`cluster-admin`, `cluster-w100`, `cluster-w200`)와 사용자 세 명을 가진 kubeconfig를 만든다. 클러스터 주소와 CA는 지금 쓰는 kubeconfig에서 가져오고, 사용자 인증서는 연습용 자체 서명 인증서라 실제 인증에는 쓸 수 없다. 현재 context는 `cluster-w200` 이다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q01_kubeconfig_contexts
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

A kubeconfig file is stored at `/opt/course/1/kubeconfig`. Read it and save the following.

1. Save every context name defined in it to `/opt/course/1/contexts`, one name per line.
2. Save the name of the active (current) context to `/opt/course/1/current-context`.
3. Save the client certificate of user `account-0027`, base64-decoded (PEM text), to `/opt/course/1/cert`.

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

[↑ 문항 목록](../README.md) · [q02 →](../q02_helm_operator_crd/question.md)
