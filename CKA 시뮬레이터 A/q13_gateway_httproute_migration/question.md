# q13 — Migrate Ingress rules to an HTTPRoute with header matching

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Services & Networking (20%) |
| Points | 8 |
| Host | `controlplane` |
| Target time | 8 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

Gateway API CRD와 NGINX Gateway Fabric(NodePort 데이터 플레인)을 설치하고 namespace `project-r500` 에 Gateway `main` 과 백엔드 두 개(`web-desktop`, `web-mobile`, 각각 `desktop`·`mobile` 문자열을 응답)를 만든다. 옛 Ingress 매니페스트는 `/opt/course/13/ingress.yaml` 에 파일로만 둔다. Gateway 주소는 `/opt/course/13/gateway-url` 에 적고, 권한이 있으면 `/etc/hosts` 에 `r500.gateway` 를 등록한다. NGINX Gateway Fabric은 b08 등 다른 Gateway 문제에서도 쓰므로 cleanup이 지우지 않는다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q13_gateway_httproute_migration
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Project r500 is moving from an Ingress to the Gateway API. The old Ingress manifest is at `/opt/course/13/ingress.yaml`. A Gateway already exists in Namespace `project-r500` and is reachable at the URL stored in `/opt/course/13/gateway-url` (`http://r500.gateway:<NodePort>`).

1. Create HTTPRoute `traffic-director` in `project-r500`, attached to the existing Gateway, that reproduces the routes of the old Ingress.
2. Add path `/auto`: requests whose `User-Agent` header is exactly `mobile` go to the mobile backend, all other requests go to the desktop backend.
3. Confirm with `U=$(cat /opt/course/13/gateway-url)` and then `curl $U/desktop`, `curl $U/mobile`, `curl $U/auto -H "User-Agent: mobile"` and plain `curl $U/auto`.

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

[↑ 문항 목록](../README.md) · [← q12](../q12_deployment_one_per_node/question.md) · [q14 →](../q14_certificate_expiration/question.md)
