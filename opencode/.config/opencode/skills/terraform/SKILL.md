---
name: terraform
description: Terraform, OpenTofu, and Terragrunt guidance for safe infrastructure-as-code changes, state management, module design, drift detection, and plan/apply workflows.
license: MIT
compatibility: opencode
metadata:
  domain: iac
  focus: terraform-devops
---

## Use when

- Working on `.tf`, `.tfvars`, `.hcl`, `terragrunt.hcl`, Terraform/OpenTofu modules, backend configs, or provider upgrades.
- Reviewing infrastructure changes, state migrations, resource replacements, or blast radius.

## Rules

- Always inspect `plan` or `diff` output before recommending `apply` or `destroy`.
- Never read or paste `.tfstate`, `.tfstate.*`, or secret `.tfvars` values.
- Keep module interfaces small with explicit variable types, descriptions, and validations.
- Pin provider and module version constraints. Avoid unpinned `latest` or broad ranges in production stacks.
- Flag destructive or replacing changes (`-/+`, `destroy`, `force replacement`) before execution, and check `prevent_destroy` or `moved` blocks when refactoring.
- Do not edit `.terraform/`, `.terragrunt-cache/`, or lockfiles manually unless updating provider constraints.

## Verification

- Discover wrapper commands first (`Makefile`, `Taskfile.yml`, Terragrunt stack, CI workflow).
- Focused checks:
  - `terraform fmt -check -recursive`
  - `terraform validate`
  - `terraform plan -out=tfplan` (or `tofu plan`, `terragrunt plan`)
  - `tflint` / `trivy` / `checkov` if configured in the repo

## DevOps checks

- Confirm remote state backend locking, encryption, workspace/environment targeting, and IAM least privilege.
- Call out blast radius, drift risk, downtime/replacement impact, and rollback or `terraform import` / `moved` steps.
