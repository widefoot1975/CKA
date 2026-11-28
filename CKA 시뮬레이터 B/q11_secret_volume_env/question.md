# q11 — Mount one Secret as files and expose another as env vars

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Workloads & Scheduling (15%) |
| Points | 6 |
| Host | `controlplane` |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

이전 실습의 namespace `secret` 을 지우고 `/opt/course/11/secret1.yaml` 을 만든다. 이 파일의 namespace 값을 그대로 믿지 말 것.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q11_secret_volume_env
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Create Namespace `secret` and do the following in it.

1. Create Pod `secret-pod` (image `busybox:1`) that stays running, for example with `sleep 1d`.
2. Create the Secret defined in `/opt/course/11/secret1.yaml` and mount it read-only into the Pod at `/tmp/secret1`.
3. Create Secret `secret2` with `user=user1` and `pass=1234` and expose these keys in the container as env vars `APP_USER` and `APP_PASS`.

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

[↑ 문항 목록](../README.md) · [← q10](../q10_storageclass_retain_job/question.md) · [q12 →](../q12_pod_on_controlplane_only/question.md)
