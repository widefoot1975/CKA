# q06 — Static PV, matching PVC and a Deployment that mounts it · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Provision storage manually and use it from a Deployment.
>
> 1. Create PersistentVolume `safari-pv`: 2Gi, `ReadWriteOnce`, hostPath `/Volumes/Data`, no storageClassName.
> 2. Create PersistentVolumeClaim `safari-pvc` in Namespace `project-t230`: request 2Gi, `ReadWriteOnce`, no storageClassName. It must bind to `safari-pv`.
> 3. Create Deployment `safari` in `project-t230` with image `httpd:2-alpine` that mounts the claim at `/tmp/safari-data`.

**해석**

스토리지를 수동으로 준비하고 Deployment에서 사용한다.

1. PersistentVolume `safari-pv` 를 만든다: 2Gi, `ReadWriteOnce`, hostPath `/Volumes/Data`, storageClassName 없음.
2. Namespace `project-t230` 에 PersistentVolumeClaim `safari-pvc` 를 만든다: 2Gi 요청, `ReadWriteOnce`, storageClassName 없음. `safari-pv` 에 바인딩되어야 한다.
3. `project-t230` 에 이미지 `httpd:2-alpine` 의 Deployment `safari` 를 만들고 그 클레임을 `/tmp/safari-data` 에 마운트한다.

## 모범 풀이

```yaml
apiVersion: v1
kind: PersistentVolume
metadata:
  name: safari-pv
spec:
  capacity:
    storage: 2Gi
  accessModes: ["ReadWriteOnce"]
  hostPath:
    path: /Volumes/Data
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: safari-pvc
  namespace: project-t230
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 2Gi
```

**주의: 클러스터에 default StorageClass가 있으면** storageClassName을 생략한 PVC에 기본 클래스가 자동으로 붙어 PV와 매칭되지 않습니다.
`kubectl get sc` 에서 `(default)` 가 보이면 PVC에 `storageClassName: ""` 를 명시해 정적 바인딩을 강제합니다.

```bash
kubectl apply -f 6_pv_pvc.yaml
kubectl -n project-t230 create deploy safari --image=httpd:2-alpine --dry-run=client -o yaml > 6_dep.yaml
```

```yaml
# 6_dep.yaml 의 template.spec 에 추가
      volumes:
      - name: data
        persistentVolumeClaim:
          claimName: safari-pvc
      containers:
      - name: httpd
        image: httpd:2-alpine
        volumeMounts:
        - name: data
          mountPath: /tmp/safari-data
```

## 검증

```bash
kubectl -n project-t230 get pv,pvc            # 둘 다 Bound
kubectl -n project-t230 describe pod -l app=safari | grep -A2 Mounts
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: PV는 클러스터 범위(namespace 없음), PVC는 네임스페이스 범위. default StorageClass 유무를 먼저 확인한다.

## 참고 문서

- https://kubernetes.io/docs/tasks/configure-pod-container/configure-persistent-volume-storage/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q07 →](../q07_resource_usage_scripts/question.md)
