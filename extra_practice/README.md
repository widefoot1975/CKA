# extra_practice

| 항목 | 내용 |
|---|---|
| 출처 | 자체 정리 — 모의고사 세트와 별도로 추가한 단독 연습 문제 |
| 성격 | 세트(17문항 100점)에 묶이지 않은 개별 문항. 진행 표(`update_progress.py`) 집계 대상이 아닙니다 |

문제는 영문(`question.md`), 풀이는 한글(`solution.md`)입니다. 각 문제는 `## Setup` 의 `setup.sh` 로 상황을 만든 뒤, 메타 표의 `Host` 로 `ssh` 해서 풉니다.

## 문항

| # | 문제 | 도메인 | 배점 | 목표 | 링크 |
|---|---|---|---|---|---|
| x01 | Render a pinned Argo CD chart without CRDs, then install it | Cluster Arch | 7 | 7분 | [Q](q01_argocd_helm_template_pinned_version/question.md) · [S](q01_argocd_helm_template_pinned_version/solution.md) |
| x02 | Create a PriorityClass one below the user maximum and apply it | Workloads | 5 | 5분 | [Q](q02_priorityclass_one_below_user_max/question.md) · [S](q02_priorityclass_one_below_user_max/solution.md) |
