# q13 — Migrate Ingress rules to an HTTPRoute with header matching · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Project r500 is moving from an Ingress to the Gateway API. The old Ingress manifest is at `/opt/course/13/ingress.yaml`. A Gateway already exists in Namespace `project-r500` and is reachable at the URL stored in `/opt/course/13/gateway-url` (`http://r500.gateway:<NodePort>`).
>
> 1. Create HTTPRoute `traffic-director` in `project-r500`, attached to the existing Gateway, that reproduces the routes of the old Ingress.
> 2. Add path `/auto`: requests whose `User-Agent` header is exactly `mobile` go to the mobile backend, all other requests go to the desktop backend.
> 3. Confirm with `U=$(cat /opt/course/13/gateway-url)` and then `curl $U/desktop`, `curl $U/mobile`, `curl $U/auto -H "User-Agent: mobile"` and plain `curl $U/auto`.

**해석**

Project r500 이 Ingress에서 Gateway API로 옮긴다. 기존 Ingress 매니페스트는 `/opt/course/13/ingress.yaml` 에 있다. Namespace `project-r500` 에 Gateway가 이미 있고 `/opt/course/13/gateway-url` 에 적힌 주소(`http://r500.gateway:<NodePort>`)로 접근된다.

1. 기존 Gateway에 붙는 HTTPRoute `traffic-director` 를 `project-r500` 에 만들어 예전 Ingress의 라우트를 그대로 재현한다.
2. 경로 `/auto` 를 추가한다: `User-Agent` 헤더가 정확히 `mobile` 이면 mobile 백엔드로, 나머지는 모두 desktop 백엔드로 보낸다.
3. `U=$(cat /opt/course/13/gateway-url)` 후 `curl $U/desktop`, `curl $U/mobile`, `curl $U/auto -H "User-Agent: mobile"`, 그냥 `curl $U/auto` 로 확인한다.

## 모범 풀이

```bash
kubectl -n project-r500 get gateway                 # 이름(예: main)과 listener 확인
cat /opt/course/13/ingress.yaml                     # path·pathType·backend service·port 를 옮겨 적는다
kubectl -n project-r500 get svc
```

```yaml
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: traffic-director
  namespace: project-r500
spec:
  parentRefs:
  - name: main                    # 실제 Gateway 이름
  rules:
  - matches:
    - path: {type: PathPrefix, value: /desktop}
    backendRefs:
    - name: web-desktop           # ingress.yaml 의 서비스 이름·포트로 바꾼다
      port: 80
  - matches:
    - path: {type: PathPrefix, value: /mobile}
    backendRefs:
    - name: web-mobile
      port: 80
  - matches:                      # 헤더 조건이 있는 규칙
    - path: {type: PathPrefix, value: /auto}
      headers:
      - {type: Exact, name: user-agent, value: mobile}
    backendRefs:
    - name: web-mobile
      port: 80
  - matches:                      # 나머지 /auto
    - path: {type: PathPrefix, value: /auto}
    backendRefs:
    - name: web-desktop
      port: 80
```

**한 `matches` 항목 안의 path와 headers는 AND**, `matches` 배열의 여러 항목은 OR입니다. 헤더 조건을 별도 항목으로 쓰면 "/auto 이거나 UA가 mobile" 이 되어 틀립니다.
Gateway API는 더 구체적인 매치(헤더 포함)를 우선하므로 두 `/auto` 규칙의 순서는 상관없습니다.

## 검증

```bash
U=$(cat /opt/course/13/gateway-url)
curl -s $U/desktop
curl -s $U/mobile
curl -s $U/auto -H "User-Agent: mobile"   # mobile 응답
curl -s $U/auto                           # desktop 응답
kubectl -n project-r500 describe httproute traffic-director | grep -A5 Conditions   # Accepted True
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: Ingress → HTTPRoute 변환은 path·pathType·backend를 1:1로 옮긴다. 같은 match 항목 안 = AND.

## 참고 문서

- https://gateway-api.sigs.k8s.io/guides/http-routing/
- https://gateway-api.sigs.k8s.io/reference/spec/#httproutematch

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q14 →](../q14_certificate_expiration/question.md)
