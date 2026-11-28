# q04 — Readiness probe that waits for another Service · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work in Namespace `default`. A Service `service-am-i-ready` already exists but has no endpoints yet.
>
> 1. Create Pod `ready-if-service-ready` (image `nginx:1-alpine`) with a liveness probe that runs the command `true`.
> 2. Give it a readiness probe that succeeds only when `http://service-am-i-ready:80` answers, for example with `wget -T2 -O- http://service-am-i-ready:80`. Confirm the Pod is not Ready.
> 3. Create Pod `am-i-ready` (image `nginx:1-alpine`) with label `id=cross-server-ready` so that it becomes the endpoint of the Service.
> 4. Confirm that `ready-if-service-ready` turns Ready.

**해석**

Namespace `default` 에서 작업한다. Service `service-am-i-ready` 는 이미 있지만 아직 엔드포인트가 없다.

1. 명령 `true` 를 실행하는 liveness probe를 가진 Pod `ready-if-service-ready`(이미지 `nginx:1-alpine`)를 만든다.
2. `http://service-am-i-ready:80` 이 응답할 때만 성공하는 readiness probe를 준다(예: `wget -T2 -O- http://service-am-i-ready:80`). Pod가 Ready가 아님을 확인한다.
3. 라벨 `id=cross-server-ready` 를 가진 Pod `am-i-ready`(이미지 `nginx:1-alpine`)를 만들어 Service의 엔드포인트가 되게 한다.
4. `ready-if-service-ready` 가 Ready로 바뀌는지 확인한다.

## 모범 풀이

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: ready-if-service-ready
spec:
  containers:
  - name: nginx
    image: nginx:1-alpine
    livenessProbe:
      exec:
        command: ["true"]
    readinessProbe:
      exec:
        command: ["sh", "-c", "wget -T2 -O- http://service-am-i-ready:80"]
```

`httpGet` probe는 자기 Pod IP에만 요청하므로 다른 Service를 확인하려면 `exec` 로 써야 합니다.

```bash
kubectl apply -f 4.yaml
kubectl get pod ready-if-service-ready          # 0/1 Running
kubectl run am-i-ready --image=nginx:1-alpine --labels=id=cross-server-ready
kubectl get endpointslice -l kubernetes.io/service-name=service-am-i-ready
```

## 검증

```bash
kubectl get pod ready-if-service-ready -w      # 잠시 뒤 1/1
kubectl describe pod ready-if-service-ready | grep -A2 Readiness
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: 다른 서비스에 의존하는 readiness는 exec probe. Service selector와 라벨이 맞아야 엔드포인트가 생긴다.

## 참고 문서

- https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q05 →](../q05_kubectl_sorting_scripts/question.md)
