# CKA 시뮬레이터 A

| 항목 | 내용 |
|---|---|
| 출처 | killer.sh CKA Simulator A (Kubernetes 1.34) 세션을 풀고 **직접 다시 정리한 기록** |
| 성격 | 본 문항 17개 + Preview 3개. 시뮬레이터 환경(`ssh <host>`)에서 풉니다 |
| 응시일 |  |
| 제한 시간 | 120분 (목표 시간 합계 102분) |
| 실제 소요 |  |
| 점수 | / 100 (합격선 66) |

> 공개 저장소이므로 killer.sh 의 문제 원문과 해설은 옮기지 않았습니다. 문제는 요구사항을 영어로 다시 쓴 것이고,
> 풀이는 한국어로 새로 작성했습니다. 리소스 이름·경로·호스트는 시뮬레이터에서 바로 풀 수 있도록 그대로 두었습니다.
> 풀이는 살아 있는 클러스터에서 실행 검증하지 않았으니, 시뮬레이터의 공식 해설과 대조해 보세요.

문제는 영문(`question.md`), 풀이는 한글(`solution.md`)입니다. 걸린 시간과 점수는 각 `question.md` 의 `## Record` 에 적습니다.

## 문항

| # | 문제 | 도메인 | Host | 목표 | 결과 | 링크 |
|---|---|---|---|---|---|---|
| q01 | Extract information from a kubeconfig file | Cluster Arch | `cka9412` | 4분 | ☐ | [Q](q01_kubeconfig_contexts/question.md) · [S](q01_kubeconfig_contexts/solution.md) |
| q02 | Install an operator with Helm and create its custom resource | Cluster Arch | `cka7968` | 8분 | ☐ | [Q](q02_helm_operator_crd/question.md) · [S](q02_helm_operator_crd/solution.md) |
| q03 | Scale down the workload that owns two pods | Workloads | `cka3962` | 2분 | ☐ | [Q](q03_scale_statefulset/question.md) · [S](q03_scale_statefulset/solution.md) |
| q04 | Identify the pods evicted first under resource pressure | Workloads | `cka2556` | 4분 | ☐ | [Q](q04_qos_eviction_order/question.md) · [S](q04_qos_eviction_order/solution.md) |
| q05 | Replace a custom autoscaler with an HPA in Kustomize overlays | Workloads | `cka5774` | 10분 | ☐ | [Q](q05_kustomize_hpa/question.md) · [S](q05_kustomize_hpa/solution.md) |
| q06 | Static PV, matching PVC and a Deployment that mounts it | Storage | `cka7968` | 6분 | ☐ | [Q](q06_pv_pvc_deployment/question.md) · [S](q06_pv_pvc_deployment/solution.md) |
| q07 | Scripts that report node and pod resource usage | Troubleshooting | `cka5774` | 2분 | ☐ | [Q](q07_resource_usage_scripts/question.md) · [S](q07_resource_usage_scripts/solution.md) |
| q08 | Bring an outdated node to the control plane version and join it | Cluster Arch | `cka3962` | 10분 | ☐ | [Q](q08_upgrade_and_join_node/question.md) · [S](q08_upgrade_and_join_node/solution.md) |
| q09 | Call the Kubernetes API from inside a pod with its ServiceAccount | Cluster Arch | `cka9412` | 6분 | ☐ | [Q](q09_query_api_from_pod/question.md) · [S](q09_query_api_from_pod/solution.md) |
| q10 | ServiceAccount allowed only to create Secrets and ConfigMaps | Cluster Arch | `cka3962` | 4분 | ☐ | [Q](q10_rbac_create_only/question.md) · [S](q10_rbac_create_only/solution.md) |
| q11 | DaemonSet that also runs on control plane nodes | Workloads | `cka2556` | 5분 | ☐ | [Q](q11_daemonset_all_nodes/question.md) · [S](q11_daemonset_all_nodes/solution.md) |
| q12 | Deployment that places at most one pod per worker node | Workloads | `cka2556` | 7분 | ☐ | [Q](q12_deployment_one_per_node/question.md) · [S](q12_deployment_one_per_node/solution.md) |
| q13 | Migrate Ingress rules to an HTTPRoute with header matching | Networking | `cka7968` | 10분 | ☐ | [Q](q13_gateway_httproute_migration/question.md) · [S](q13_gateway_httproute_migration/solution.md) |
| q14 | Check API server certificate expiry and prepare its renewal | Cluster Arch | `cka9412` | 4분 | ☐ | [Q](q14_certificate_expiration/question.md) · [S](q14_certificate_expiration/solution.md) |
| q15 | Restrict a backend to two database ports with an egress policy | Networking | `cka7968` | 7분 | ☐ | [Q](q15_networkpolicy_backend_egress/question.md) · [S](q15_networkpolicy_backend_egress/solution.md) |
| q16 | Back up CoreDNS config and add a second cluster domain | Networking | `cka5774` | 7분 | ☐ | [Q](q16_coredns_custom_domain/question.md) · [S](q16_coredns_custom_domain/solution.md) |
| q17 | Inspect a pod's container on the node with crictl | Troubleshooting | `cka2556` | 6분 | ☐ | [Q](q17_crictl_container_info/question.md) · [S](q17_crictl_container_info/solution.md) |
|  | **합계** |  |  | **102분** |  |  |

## Preview 문항

시뮬레이터 세션과 함께 제공되는 추가 연습 문제입니다. 점수에는 들어가지 않습니다.

| # | 문제 | 도메인 | Host | 목표 | 결과 | 링크 |
|---|---|---|---|---|---|---|
| p1 | Collect etcd TLS settings from its static pod | Cluster Arch | `cka9412` | 5분 | ☐ | [Q](p1_etcd_information/question.md) · [S](p1_etcd_information/solution.md) |
| p2 | Trace the iptables rules kube-proxy creates for a Service | Networking | `cka3962` | 6분 | ☐ | [Q](p2_kube_proxy_iptables/question.md) · [S](p2_kube_proxy_iptables/solution.md) |
| p3 | Move new Services to a different Service CIDR | Networking | `cka9412` | 8분 | ☐ | [Q](p3_change_service_cidr/question.md) · [S](p3_change_service_cidr/solution.md) |
