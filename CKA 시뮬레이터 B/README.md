# CKA 시뮬레이터 B

| 항목 | 내용 |
|---|---|
| 출처 | killer.sh CKA Simulator B (Kubernetes 1.34)의 문항을 **직접 다시 쓴 것** (원문·해설은 옮기지 않음) |
| 성격 | 전 범위 모의고사 — 본 문항 17개. 배점은 killer.sh 가 공개하지 않아 단계 수에 맞춰 직접 정했습니다 |
| 응시일 |  |
| 제한 시간 | 120분 (목표 시간 합계 105분, 여유 15분) |
| 실제 소요 |  |
| 점수 | / 100 (합격선 66) |

문제는 영문(`question.md`), 풀이는 한글(`solution.md`)입니다. `solution.md` 맨 앞에 한글 해석이 있으니, 풀이를 보기 전에 영문을 제대로 읽었는지 먼저 대조하세요.

## 실습 환경 — Killercoda two-node

모든 문항은 **[Killercoda Kubernetes two-node playground](https://killercoda.com/playgrounds/course/kubernetes-playgrounds/two-node)**
(`controlplane` + `node01`, root 셸)에서 풀 수 있게 고쳤습니다. 노드 작업은 `controlplane` 에서 `ssh node01` 로 들어갑니다.
노드가 두 대뿐이라 호스트·노드 이름은 이 환경에 맞췄고, q15 는 `node01` 의 kube-proxy를 대상으로 바꿨습니다.

```bash
# controlplane 에서 — 한글 깨짐 방지 후 저장소 받기
export LANG=C.UTF-8 LC_ALL=C.UTF-8
git clone https://github.com/widefoot1975/CKA.git && cd "CKA/CKA 시뮬레이터 B"
cd q01_dns_fqdn_configmap && bash setup.sh
```

각 문제는 `## Setup` 의 `setup.sh` 로 상황을 만든 뒤 풉니다. Killercoda 세션에는 시간 제한이 있어, 세션이 끝나면 setup 부터 다시 해야 합니다.
`q10` 은 Local Path Provisioner를 설치하고, `q17` 은 `alpine/k8s` 이미지를 받습니다. `q06`(kubelet 고장)과 `q09`(scheduler 정지)는
컨트롤 플레인을 직접 건드리므로 풀고 나면 꼭 `cleanup.sh` 를 실행하세요. killer.sh 세션 안에서 풀 때는 setup 없이 시뮬레이터가 알려 주는 호스트로 들어가면 됩니다.

> 공개 저장소이므로 killer.sh 의 문제 원문과 해설은 옮기지 않았습니다. 풀이와 스크립트는 직접 작성했고 살아 있는 클러스터에서
> 실행 검증하지 않았습니다(`bash -n` 과 yaml 파싱만 확인). 시뮬레이터의 공식 해설과 대조해 보세요.

## 문항

`목표`는 배점에 비례해 배분한 **시간 예산**입니다 (일반 문항 배점×1분, Troubleshooting 배점×1.33분). 걸린 시간과 점수는 각 `question.md` 맨 아래 `## Record` 에만 적고 `python3 scripts/update_progress.py` 를 실행하세요. 이 표의 `실제`·`결과` 와 아래 도메인별 실점이 채워집니다.

| # | 문제 | 도메인 | 배점 | 목표 | 실제 | 결과 | 링크 |
|---|---|---|---|---|---|---|---|
| 01 | Fill a ConfigMap with correct cluster DNS names | Networking | 6 | 6분 |  | ☐ | [Q](q01_dns_fqdn_configmap/question.md) · [S](q01_dns_fqdn_configmap/solution.md) |
| 02 | Static pod on the control plane exposed through a NodePort | Cluster Arch | 6 | 6분 |  | ☐ | [Q](q02_static_pod_nodeport/question.md) · [S](q02_static_pod_nodeport/solution.md) |
| 03 | Read issuer and key usage of the kubelet certificates | Cluster Arch | 5 | 5분 |  | ☐ | [Q](q03_kubelet_cert_info/question.md) · [S](q03_kubelet_cert_info/solution.md) |
| 04 | Readiness probe that waits for another Service | Workloads | 6 | 6분 |  | ☐ | [Q](q04_readiness_depends_on_service/question.md) · [S](q04_readiness_depends_on_service/solution.md) |
| 05 | Scripts that list pods sorted by age and by UID | Troubleshooting | 3 | 4분 |  | ☐ | [Q](q05_kubectl_sorting_scripts/question.md) · [S](q05_kubectl_sorting_scripts/solution.md) |
| 06 | Bring a stopped kubelet back on the control plane | Troubleshooting | 7 | 9분 |  | ☐ | [Q](q06_fix_kubelet_service/question.md) · [S](q06_fix_kubelet_service/solution.md) |
| 07 | Record the etcd version and take a snapshot | Cluster Arch | 6 | 6분 |  | ☐ | [Q](q07_etcd_version_snapshot/question.md) · [S](q07_etcd_version_snapshot/solution.md) |
| 08 | Find out how each control plane component is run | Cluster Arch | 5 | 5분 |  | ☐ | [Q](q08_controlplane_components/question.md) · [S](q08_controlplane_components/solution.md) |
| 09 | Stop the scheduler and place a pod by hand | Workloads | 7 | 7분 |  | ☐ | [Q](q09_manual_scheduling/question.md) · [S](q09_manual_scheduling/solution.md) |
| 10 | Retained StorageClass and a PVC for a backup Job | Storage | 7 | 7분 |  | ☐ | [Q](q10_storageclass_retain_job/question.md) · [S](q10_storageclass_retain_job/solution.md) |
| 11 | Mount one Secret as files and expose another as env vars | Workloads | 6 | 6분 |  | ☐ | [Q](q11_secret_volume_env/question.md) · [S](q11_secret_volume_env/solution.md) |
| 12 | Pin a pod to control plane nodes without new labels | Workloads | 4 | 4분 |  | ☐ | [Q](q12_pod_on_controlplane_only/question.md) · [S](q12_pod_on_controlplane_only/solution.md) |
| 13 | Three containers sharing an emptyDir volume | Workloads | 6 | 6분 |  | ☐ | [Q](q13_multi_container_shared_volume/question.md) · [S](q13_multi_container_shared_volume/solution.md) |
| 14 | Collect basic facts about the cluster | Cluster Arch | 5 | 5분 |  | ☐ | [Q](q14_cluster_information/question.md) · [S](q14_cluster_information/solution.md) |
| 15 | Capture events caused by killing kube-proxy | Troubleshooting | 6 | 8분 |  | ☐ | [Q](q15_cluster_event_logging/question.md) · [S](q15_cluster_event_logging/solution.md) |
| 16 | List namespaced resource types and find the busiest namespace | Cluster Arch | 5 | 5분 |  | ☐ | [Q](q16_namespaced_resources_roles/question.md) · [S](q16_namespaced_resources_roles/solution.md) |
| 17 | Fix operator RBAC and add a custom resource through Kustomize | Cluster Arch | 10 | 10분 |  | ☐ | [Q](q17_operator_rbac_kustomize/question.md) · [S](q17_operator_rbac_kustomize/solution.md) |
|  | **합계** |  | **100** | **105분** |  |  |  |

## 도메인별 실점

killer.sh 시뮬레이터는 공식 도메인 비중을 그대로 따르지 않습니다. 배점 합이 비중과 다른 것은 그 때문입니다.

| 도메인 | 비중 | 배점 합 | 목표 시간 | 획득 | 손실 |
|---|---|---|---|---|---|
| Troubleshooting | 30% | 16 | 21분 |  |  |
| Cluster Architecture, Installation & Configuration | 25% | 42 | 42분 |  |  |
| Services & Networking | 20% | 6 | 6분 |  |  |
| Workloads & Scheduling | 15% | 29 | 29분 |  |  |
| Storage | 10% | 7 | 7분 |  |  |

## 회고

**잘한 것**

-

**놓친 것**

-

**시간을 많이 쓴 문항** (목표 대비 초과)

-

**다음 회차까지 할 것**

- [ ]
