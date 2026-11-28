# q10 — Retained StorageClass and a PVC for a backup Job

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Storage (10%) |
| Points | 7 |
| Host | `controlplane` |
| Target time | 7 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

Local Path Provisioner가 없으면 설치하고(StorageClass `local-path`), namespace `project-bern` 과 `/opt/course/10/backup.yaml`(emptyDir를 쓰는 Job)을 만든다. 이전 실습의 StorageClass `local-backup` 과 Retain으로 남은 PV도 지운다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q10_storageclass_retain_job
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

A backup Job in `/opt/course/10/backup.yaml` (Namespace `project-bern`) currently writes to an `emptyDir`. The Local Path Provisioner (`rancher.io/local-path`) is installed.

1. Create StorageClass `local-backup` with provisioner `rancher.io/local-path`, `volumeBindingMode: WaitForFirstConsumer`, and a reclaim policy that keeps the PV when its PVC is deleted.
2. Change the Job manifest to use a new PVC that requests `50Mi` from `local-backup`.
3. Deploy it and verify the Job completed once and the PVC is bound to a newly provisioned PV. (To re-run a Job, delete and recreate it.)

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

[↑ 문항 목록](../README.md) · [← q09](../q09_manual_scheduling/question.md) · [q11 →](../q11_secret_volume_env/question.md)
