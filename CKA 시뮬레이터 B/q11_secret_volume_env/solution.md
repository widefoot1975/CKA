# q11 — Mount one Secret as files and expose another as env vars · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Create Namespace `secret` and do the following in it.
>
> 1. Create Pod `secret-pod` (image `busybox:1`) that stays running, for example with `sleep 1d`.
> 2. Create the Secret defined in `/opt/course/11/secret1.yaml` and mount it read-only into the Pod at `/tmp/secret1`.
> 3. Create Secret `secret2` with `user=user1` and `pass=1234` and expose these keys in the container as env vars `APP_USER` and `APP_PASS`.

**해석**

Namespace `secret` 을 만들고 그 안에서 작업한다.

1. 계속 실행되는 Pod `secret-pod`(이미지 `busybox:1`)를 만든다(예: `sleep 1d`).
2. `/opt/course/11/secret1.yaml` 에 정의된 Secret을 만들고 Pod의 `/tmp/secret1` 에 읽기 전용으로 마운트한다.
3. `user=user1`, `pass=1234` 를 가진 Secret `secret2` 를 만들고 컨테이너의 환경 변수 `APP_USER`, `APP_PASS` 로 노출한다.

## 모범 풀이

```bash
kubectl create ns secret
grep namespace /opt/course/11/secret1.yaml       # 다른 namespace 로 되어 있으면 secret 으로 고친다
kubectl -n secret apply -f /opt/course/11/secret1.yaml
kubectl -n secret create secret generic secret2 --from-literal=user=user1 --from-literal=pass=1234
kubectl -n secret run secret-pod --image=busybox:1 --dry-run=client -o yaml -- sleep 1d > 11.yaml
```

```yaml
spec:
  containers:
  - name: secret-pod
    image: busybox:1
    args: ["sleep", "1d"]
    env:
    - name: APP_USER
      valueFrom:
        secretKeyRef: {name: secret2, key: user}
    - name: APP_PASS
      valueFrom:
        secretKeyRef: {name: secret2, key: pass}
    volumeMounts:
    - name: secret1
      mountPath: /tmp/secret1
      readOnly: true
  volumes:
  - name: secret1
    secret:
      secretName: secret1
```

**Secret 매니페스트의 namespace를 먼저 확인합니다.** Pod는 같은 namespace의 Secret만 참조할 수 있습니다.

## 검증

```bash
kubectl -n secret exec secret-pod -- env | grep APP_
kubectl -n secret exec secret-pod -- ls /tmp/secret1
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: secretKeyRef(env)와 secret 볼륨(파일). 주어진 yaml의 namespace를 그대로 믿지 말 것.

## 참고 문서

- https://kubernetes.io/docs/concepts/configuration/secret/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q12 →](../q12_pod_on_controlplane_only/question.md)
