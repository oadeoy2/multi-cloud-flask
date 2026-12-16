# DevSecOps Pipeline Demo

**Evidence status:** Reference implementation. Pull-request validation is designed to run without cloud credentials. Cloud plans require intentionally configured GitHub environments and OIDC trust.

## Problem

A single pipeline should validate a shared application while preserving separate AWS and Azure authentication, infrastructure, and approval boundaries. Long-lived access keys, client secrets, and stored kubeconfig files are intentionally excluded.

## Pull-request workflow

```mermaid
flowchart TD
    PR[Pull request] --> APP[Tests and compilation]
    PR --> SEC[Secrets scan]
    APP --> IMG[Build and smoke-test image]
    IMG --> VULN[Container findings]
    PR --> TF{Terraform validation}
    TF --> AWS[AWS configuration]
    TF --> AZ[Azure configuration]
    PR --> K8S[Helm lint and render]
    PR --> IAC[Checkov findings]
    SEC --> SUM[Required-job summary]
    VULN --> SUM
    AWS --> SUM
    AZ --> SUM
    K8S --> SUM
    IAC --> SUM
```

The application, secret scan, container smoke test, Terraform validation, and Helm rendering are blocking controls. Checkov and Trivy initially report findings without blocking the workflow so the repository can establish an explicit security baseline. Selected high-confidence policies can then be promoted to blocking gates.

## Optional cloud-plan workflow

```mermaid
flowchart LR
    A[Manual request] --> B{Select cloud}
    B --> C[AWS protected environment]
    B --> D[Azure protected environment]
    C --> E[GitHub OIDC to IAM role]
    D --> F[GitHub OIDC to Entra identity]
    E --> G[Terraform plan]
    F --> G
```

The plan workflow requires:

- Manual selection of one cloud
- An explicit `PLAN` confirmation
- GitHub environment configuration
- Short-lived OIDC authentication
- No automatic apply or deployment

## Five-minute interview walkthrough

1. Explain why shared application controls run once.
2. Explain why cloud authentication and Terraform paths remain separate.
3. Show the blocking tests and validation jobs.
4. Discuss the initial advisory security baseline and how policies graduate into gates.
5. Show how protected environments and OIDC replace stored cloud credentials.
6. Close with the approval boundary: this demo plans infrastructure but never applies automatically.

## Follow-up questions

- Why use OIDC rather than access keys or client secrets?
- Which checks should block a pull request?
- How would you prevent a compromised workflow from assuming the deployment role?
- How would you separate plan and apply permissions?
- How would you promote the same artifact between environments?
- How would you add image signing, provenance, and admission enforcement?
