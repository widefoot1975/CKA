# q17 — Fix operator RBAC and add a custom resource through Kustomize

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 10 |
| Host | `controlplane` |
| Target time | 10 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`/opt/course/17/operator` 에 `base` 와 `prod` overlay를 만들고 prod를 배포한다. CRD 두 개(`classes`, `students`, 그룹 `education.example.com`), operator Deployment(SA `operator`, `kubectl get students/classes` 를 반복), 권한이 모자란 Role `operator-role`, Student 세 개가 들어 있다. operator 이미지는 `alpine/k8s:1.34.1`(kubectl 과 sh 포함)이고, 받을 수 없으면 `IMG=<이미지> bash setup.sh` 로 바꾼다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q17_operator_rbac_kustomize
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

The Kustomize config in `/opt/course/17/operator` (a `base` and a `prod` overlay) installs a small operator that works with CRDs. It was deployed with `kubectl kustomize /opt/course/17/operator/prod | kubectl apply -f -`. Make every change in the base.

1. The operator must be able to `list` some custom resources. Read its logs to find out which ones and extend Role `operator-role` accordingly.
2. Add a new `Student` resource named `student4` with any name and description.
3. Deploy the changed config to prod.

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

[↑ 문항 목록](../README.md) · [← q16](../q16_namespaced_resources_roles/question.md)
