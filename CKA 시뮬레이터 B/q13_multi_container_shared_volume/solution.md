# q13 — Three containers sharing an emptyDir volume · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Create Pod `multi-container-playground` in Namespace `default` with one non-persistent volume mounted into every container.
>
> 1. Container `c1` (image `nginx:1-alpine`) has the name of its node in env var `MY_NODE_NAME`.
> 2. Container `c2` (image `busybox:1`) appends the output of `date` to `date.log` in the shared volume every second.
> 3. Container `c3` (image `busybox:1`) streams `date.log` from the shared volume to stdout (for example `tail -f`).
> 4. Check the logs of `c3` to confirm it works.

**해석**

Namespace `default` 에 Pod `multi-container-playground` 를 만들고, 영구적이지 않은 볼륨 하나를 모든 컨테이너에 마운트한다.

1. 컨테이너 `c1`(이미지 `nginx:1-alpine`)은 자기 노드 이름을 환경 변수 `MY_NODE_NAME` 으로 가진다.
2. 컨테이너 `c2`(이미지 `busybox:1`)는 1초마다 `date` 출력을 공유 볼륨의 `date.log` 에 덧붙인다.
3. 컨테이너 `c3`(이미지 `busybox:1`)는 공유 볼륨의 `date.log` 를 stdout으로 계속 내보낸다(예: `tail -f`).
4. `c3` 의 로그로 동작을 확인한다.

## 모범 풀이

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: multi-container-playground
spec:
  volumes:
  - name: vol
    emptyDir: {}
  containers:
  - name: c1
    image: nginx:1-alpine
    env:
    - name: MY_NODE_NAME
      valueFrom:
        fieldRef:
          fieldPath: spec.nodeName
    volumeMounts:
    - {name: vol, mountPath: /vol}
  - name: c2
    image: busybox:1
    command: ["sh", "-c", "while true; do date >> /vol/date.log; sleep 1; done"]
    volumeMounts:
    - {name: vol, mountPath: /vol}
  - name: c3
    image: busybox:1
    command: ["sh", "-c", "tail -f /vol/date.log"]
    volumeMounts:
    - {name: vol, mountPath: /vol}
```

"공유하지 않고 영구적이지 않은" 볼륨 = `emptyDir`. 노드 이름은 downward API `spec.nodeName`.

## 검증

```bash
kubectl exec multi-container-playground -c c1 -- env | grep MY_NODE_NAME
kubectl logs multi-container-playground -c c3 --tail=3
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: emptyDir는 Pod 안 컨테이너끼리만 공유한다. downward API fieldRef `spec.nodeName`.

## 참고 문서

- https://kubernetes.io/docs/tasks/inject-data-application/environment-variable-expose-pod-information/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q14 →](../q14_cluster_information/question.md)
