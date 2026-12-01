---
name: kubernetes
description: Kubernetes and Helm guidance for manifests, charts, Kustomize overlays, workloads, networking, RBAC, rollouts, and cluster operational safety.
license: MIT
compatibility: opencode
metadata:
  domain: orchestration
  focus: kubernetes-devops
---

## Use when

- Working on Kubernetes YAML manifests, Helm charts (`Chart.yaml`, `values.yaml`, templates), Kustomize (`kustomization.yaml`), Operators, or ArgoCD/Flux GitOps configs.
- Reviewing deployments, RBAC, ingress/gateway routes, resource requests/limits, probes, or rollout safety.

## Rules

- Always verify the target cluster context and namespace before running or suggesting any `kubectl` or `helm` command.
- Prefer `diff`, `template`, or `--dry-run=server` before `apply`, `upgrade`, or `delete`.
- Never read or print `kubeconfig*` files or decoded `Secret` manifests.
- Define explicit CPU/memory requests and limits, readiness/liveness/startup probes, and PodDisruptionBudgets for production workloads.
- Keep RBAC least-privilege: avoid wildcard verbs/resources and cluster-admin bindings unless strictly required.
- Pin container image tags (avoid mutable `:latest` in production) and set `securityContext` (`runAsNonRoot`, `readOnlyRootFilesystem`, dropped capabilities) where supported.

## Verification

- Render and validate locally first:
  - `helm lint <chart>`
  - `helm template <release> <chart> -f <values.yaml>`
  - `kustomize build <overlay>`
  - `kubectl diff -f <manifest>`
  - `kubeconform` / `kyverno` / `trivy` if configured in the repo

## DevOps checks

- Confirm rollout strategy (`maxUnavailable`, `maxSurge`), selector immutability, PVC retention/reclaim policy, HPA/VPA interactions, and rollback path (`helm rollback` / GitOps revert).
- Check NetworkPolicies, Ingress/TLS termination, and observability (metrics endpoints, structured logs, alerts).
