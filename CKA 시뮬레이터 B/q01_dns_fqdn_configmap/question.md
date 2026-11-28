# q01 — Fill a ConfigMap with correct cluster DNS names

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Services & Networking (20%) |
| Points | 6 |
| Host | `controlplane` |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `lima-workload` 에 헤드리스 Service `department`·`section` 과 Pod들(`section100`·`section200` 은 `hostname`·`subdomain` 지정)을 만들고, namespace `lima-control` 에 ConfigMap `control-config`(틀린 값 네 개)와 그것을 env로 읽는 Deployment `controller` 를 만든다. controller의 readiness probe는 네 이름을 모두 `nslookup` 해서 성공해야 Ready가 된다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q01_dns_fqdn_configmap
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Deployment `controller` in Namespace `lima-control` reads four DNS names from its ConfigMap and only becomes Ready when all of them resolve.

1. Set `DNS_1` to the FQDN of Service `kubernetes` in Namespace `default`.
2. Set `DNS_2` to the FQDN of the headless Service `department` in Namespace `lima-workload`.
3. Set `DNS_3` to an FQDN for Pod `section100` in `lima-workload` that keeps working when the Pod IP changes.
4. Set `DNS_4` to the FQDN of a Pod with IP `1.2.3.4` in Namespace `kube-system`.
5. Make sure the Deployment picks up the new values and its Pods become Ready. `nslookup` is available in the controller Pods.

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

[↑ 문항 목록](../README.md) · [q02 →](../q02_static_pod_nodeport/question.md)
