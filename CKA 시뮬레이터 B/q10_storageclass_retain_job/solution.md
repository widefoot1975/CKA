# q10 — Retained StorageClass and a PVC for a backup Job · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> A backup Job in `/opt/course/10/backup.yaml` (Namespace `project-bern`) currently writes to an `emptyDir`. The Local Path Provisioner (`rancher.io/local-path`) is installed.
>
> 1. Create StorageClass `local-backup` with provisioner `rancher.io/local-path`, `volumeBindingMode: WaitForFirstConsumer`, and a reclaim policy that keeps the PV when its PVC is deleted.
> 2. Change the Job manifest to use a new PVC that requests `50Mi` from `local-backup`.
> 3. Deploy it and verify the Job completed once and the PVC is bound to a newly provisioned PV. (To re-run a Job, delete and recreate it.)

**해석**

`/opt/course/10/backup.yaml` 의 백업 Job(Namespace `project-bern`)은 지금 `emptyDir` 에 쓴다. Local Path Provisioner(`rancher.io/local-path`)가 설치되어 있다.

1. provisioner `rancher.io/local-path`, `volumeBindingMode: WaitForFirstConsumer` 이고 PVC를 지워도 PV가 남는 reclaim 정책의 StorageClass `local-backup` 을 만든다.
2. Job 매니페스트를 고쳐 `local-backup` 에서 `50Mi` 를 요청하는 새 PVC를 쓰게 한다.
3. 배포하고 Job이 한 번 완료되었는지, PVC가 새로 만들어진 PV에 바인딩되었는지 확인한다. (Job을 다시 돌리려면 지우고 다시 만든다.)

## 모범 풀이

```yaml
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: local-backup
provisioner: rancher.io/local-path
reclaimPolicy: Retain
volumeBindingMode: WaitForFirstConsumer
```

`backup.yaml` 맨 앞에 PVC를 추가하고 Job의 볼륨을 바꿉니다.

```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: backup-pvc
  namespace: project-bern
spec:
  accessModes: ["ReadWriteOnce"]
  storageClassName: local-backup
  resources:
    requests:
      storage: 50Mi
---
# Job 의 volumes 부분
      volumes:
      - name: backup
        persistentVolumeClaim:
          claimName: backup-pvc
```

```bash
kubectl apply -f sc.yaml
kubectl -n project-bern delete job backup --ignore-not-found
kubectl apply -f /opt/course/10/backup.yaml
```

`WaitForFirstConsumer` 라서 Job Pod가 뜨기 전까지 PVC는 `Pending` 입니다. 정상입니다.

## 검증

```bash
kubectl -n project-bern get job,pod,pvc
kubectl get pv | grep backup-pvc        # RECLAIM POLICY Retain, STATUS Bound
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: "PVC를 지워도 PV 유지" = `reclaimPolicy: Retain`. WaitForFirstConsumer는 소비자 Pod가 생길 때 바인딩된다.

## 참고 문서

- https://kubernetes.io/docs/concepts/storage/storage-classes/
- https://github.com/rancher/local-path-provisioner

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q11 →](../q11_secret_volume_env/question.md)
