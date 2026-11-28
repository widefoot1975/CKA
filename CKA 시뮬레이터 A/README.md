# CKA 시뮬레이터 A

| 항목 | 내용 |
|---|---|
| 출처 | killer.sh CKA Simulator A (Kubernetes 1.34)의 문항을 **직접 다시 쓴 것** (원문·해설은 옮기지 않음) |
| 성격 | 전 범위 모의고사 — 본 문항 17개 + Preview 3개. 배점은 killer.sh 가 공개하지 않아 단계 수에 맞춰 직접 정했습니다 |
| 응시일 |  |
| 제한 시간 | 120분 (목표 시간 합계 103분, 여유 17분) |
| 실제 소요 |  |
| 점수 | / 100 (합격선 66) |

문제는 영문(`question.md`), 풀이는 한글(`solution.md`)입니다. `solution.md` 맨 앞에 한글 해석이 있으니, 풀이를 보기 전에 영문을 제대로 읽었는지 먼저 대조하세요.

## 실습 환경 — Killercoda two-node

모든 문항은 **[Killercoda Kubernetes two-node playground](https://killercoda.com/playgrounds/course/kubernetes-playgrounds/two-node)**
(`controlplane` + `node01`, root 셸)에서 풀 수 있게 고쳤습니다. 노드 작업은 `controlplane` 에서 `ssh node01` 로 들어갑니다.
리소스 이름과 `/opt/course/<번호>` 경로는 시뮬레이터와 같고, 노드가 두 대뿐이라 몇 문항은 문구를 조금 바꿨습니다(q08 · q12 · q13 · q17).

```bash
# controlplane 에서 — 한글 깨짐 방지 후 저장소 받기
export LANG=C.UTF-8 LC_ALL=C.UTF-8
git clone https://github.com/widefoot1975/CKA.git && cd "CKA/CKA 시뮬레이터 A"
cd q01_kubeconfig_contexts && bash setup.sh
```

각 문제는 `## Setup` 의 `setup.sh` 로 상황을 만든 뒤 풉니다. Killercoda 세션에는 시간 제한이 있어, 세션이 끝나면 setup 부터 다시 해야 합니다.
`q07` 은 metrics-server를, `q13` 은 Gateway API와 NGINX Gateway Fabric을 설치합니다. `q08`(node01 reset)과 `p3`(Service CIDR 변경)는
클러스터를 크게 바꾸므로 세션 마지막에 푸세요. killer.sh 세션 안에서 풀 때는 setup 없이 시뮬레이터가 알려 주는 호스트로 들어가면 됩니다.

> 공개 저장소이므로 killer.sh 의 문제 원문과 해설은 옮기지 않았습니다. 풀이와 스크립트는 직접 작성했고 살아 있는 클러스터에서
> 실행 검증하지 않았습니다(`bash -n` 과 yaml 파싱만 확인). 시뮬레이터의 공식 해설과 대조해 보세요.

## 문항

`목표`는 배점에 비례해 배분한 **시간 예산**입니다 (일반 문항 배점×1분, Troubleshooting 배점×1.33분). 걸린 시간과 점수는 각 `question.md` 맨 아래 `## Record` 에만 적고 `python3 scripts/update_progress.py` 를 실행하세요. 이 표의 `실제`·`결과` 와 아래 도메인별 실점이 채워집니다.

| # | 문제 | 도메인 | 배점 | 목표 | 실제 | 결과 | 링크 |
|---|---|---|---|---|---|---|---|
| 01 | Extract information from a kubeconfig file | Cluster Arch | 4 | 4분 |  | ☐ | [Q](q01_kubeconfig_contexts/question.md) · [S](q01_kubeconfig_contexts/solution.md) |
| 02 | Install an operator with Helm and create its custom resource | Cluster Arch | 7 | 7분 |  | ☐ | [Q](q02_helm_operator_crd/question.md) · [S](q02_helm_operator_crd/solution.md) |
| 03 | Scale down the workload that owns two pods | Workloads | 3 | 3분 |  | ☐ | [Q](q03_scale_statefulset/question.md) · [S](q03_scale_statefulset/solution.md) |
| 04 | Identify the pods evicted first under resource pressure | Workloads | 5 | 5분 |  | ☐ | [Q](q04_qos_eviction_order/question.md) · [S](q04_qos_eviction_order/solution.md) |
| 05 | Replace a custom autoscaler with an HPA in Kustomize overlays | Workloads | 8 | 8분 |  | ☐ | [Q](q05_kustomize_hpa/question.md) · [S](q05_kustomize_hpa/solution.md) |
| 06 | Static PV, matching PVC and a Deployment that mounts it | Storage | 6 | 6분 |  | ☐ | [Q](q06_pv_pvc_deployment/question.md) · [S](q06_pv_pvc_deployment/solution.md) |
| 07 | Scripts that report node and pod resource usage | Troubleshooting | 4 | 5분 |  | ☐ | [Q](q07_resource_usage_scripts/question.md) · [S](q07_resource_usage_scripts/solution.md) |
| 08 | Bring an outdated node to the control plane version and join it | Cluster Arch | 8 | 8분 |  | ☐ | [Q](q08_upgrade_and_join_node/question.md) · [S](q08_upgrade_and_join_node/solution.md) |
| 09 | Call the Kubernetes API from inside a pod with its ServiceAccount | Cluster Arch | 6 | 6분 |  | ☐ | [Q](q09_query_api_from_pod/question.md) · [S](q09_query_api_from_pod/solution.md) |
| 10 | ServiceAccount allowed only to create Secrets and ConfigMaps | Cluster Arch | 5 | 5분 |  | ☐ | [Q](q10_rbac_create_only/question.md) · [S](q10_rbac_create_only/solution.md) |
| 11 | DaemonSet that also runs on control plane nodes | Workloads | 6 | 6분 |  | ☐ | [Q](q11_daemonset_all_nodes/question.md) · [S](q11_daemonset_all_nodes/solution.md) |
| 12 | Deployment that places at most one pod per worker node | Workloads | 7 | 7분 |  | ☐ | [Q](q12_deployment_one_per_node/question.md) · [S](q12_deployment_one_per_node/solution.md) |
| 13 | Migrate Ingress rules to an HTTPRoute with header matching | Networking | 8 | 8분 |  | ☐ | [Q](q13_gateway_httproute_migration/question.md) · [S](q13_gateway_httproute_migration/solution.md) |
| 14 | Check API server certificate expiry and prepare its renewal | Cluster Arch | 5 | 5분 |  | ☐ | [Q](q14_certificate_expiration/question.md) · [S](q14_certificate_expiration/solution.md) |
| 15 | Restrict a backend to two database ports with an egress policy | Networking | 7 | 7분 |  | ☐ | [Q](q15_networkpolicy_backend_egress/question.md) · [S](q15_networkpolicy_backend_egress/solution.md) |
| 16 | Back up CoreDNS config and add a second cluster domain | Networking | 6 | 6분 |  | ☐ | [Q](q16_coredns_custom_domain/question.md) · [S](q16_coredns_custom_domain/solution.md) |
| 17 | Inspect a pod's container on the node with crictl | Troubleshooting | 5 | 7분 |  | ☐ | [Q](q17_crictl_container_info/question.md) · [S](q17_crictl_container_info/solution.md) |
|  | **합계** |  | **100** | **103분** |  |  |  |

## Preview 문항

시뮬레이터 세션과 함께 제공되는 추가 연습 문제입니다. 점수와 진행 표에는 들어가지 않습니다.

| # | 문제 | 도메인 | 목표 | 링크 |
|---|---|---|---|---|
| p1 | Collect etcd TLS settings from its static pod | Cluster Arch | 5분 | [Q](p1_etcd_information/question.md) · [S](p1_etcd_information/solution.md) |
| p2 | Trace the iptables rules kube-proxy creates for a Service | Networking | 6분 | [Q](p2_kube_proxy_iptables/question.md) · [S](p2_kube_proxy_iptables/solution.md) |
| p3 | Move new Services to a different Service CIDR | Networking | 8분 | [Q](p3_change_service_cidr/question.md) · [S](p3_change_service_cidr/solution.md) |

## 도메인별 실점

killer.sh 시뮬레이터는 공식 도메인 비중을 그대로 따르지 않습니다. 배점 합이 비중과 다른 것은 그 때문입니다.

| 도메인 | 비중 | 배점 합 | 목표 시간 | 획득 | 손실 |
|---|---|---|---|---|---|
| Troubleshooting | 30% | 9 | 12분 |  |  |
| Cluster Architecture, Installation & Configuration | 25% | 35 | 35분 |  |  |
| Services & Networking | 20% | 21 | 21분 |  |  |
| Workloads & Scheduling | 15% | 29 | 29분 |  |  |
| Storage | 10% | 6 | 6분 |  |  |

## 회고

**잘한 것**

-

**놓친 것**

-

**시간을 많이 쓴 문항** (목표 대비 초과)

-

**다음 회차까지 할 것**

- [ ]
