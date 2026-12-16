# DevSecOps Delivery Pipeline

## Delivery objective

The pipeline validates the shared application once while independent AWS and Azure workflows preserve provider-specific authentication, infrastructure, state, and approval boundaries. Long-lived access keys, client secrets, and stored kubeconfig files are excluded from the delivery design.

## Workflow responsibilities

| Workflow | Responsibility |
| --- | --- |
| `devsecops.yml` | Application tests, committed-secret detection, container build and health verification, Trivy findings, Checkov findings, Helm linting, manifest rendering, and the required-job summary |
| `reusable-terraform-validation.yml` | Common Terraform setup, formatting, initialization without remote state, and configuration validation |
| `aws-delivery.yml` | AWS-path validation and a manually requested, approval-gated Terraform plan using GitHub OIDC to an IAM role |
| `azure-delivery.yml` | Azure-path validation and a manually requested, approval-gated Terraform plan using GitHub OIDC to an Entra identity |

## Pull-request controls

```mermaid
flowchart TD
    PR[Pull request] --> APP[Tests and compilation]
    PR --> SEC[Committed-secret scan]
    APP --> IMG[Build and health-check image]
    IMG --> VULN[Container findings]
    PR --> K8S[Helm lint and render]
    PR --> IAC[Infrastructure policy findings]
    SEC --> SUM[Required-job summary]
    VULN --> SUM
    K8S --> SUM
    IAC --> SUM
```

Application tests, secret detection, container health verification, and Helm rendering are blocking controls. Checkov and Trivy currently establish an explicit security baseline in advisory mode. High-confidence policies can be promoted to blocking gates once findings and exceptions are governed.

Terraform validation is owned by the provider workflows. Both call the same reusable workflow so validation remains consistent without combining cloud credentials or deployment permissions.

## Provider plan workflows

```mermaid
flowchart TD
    A[Provider change] --> B[Reusable Terraform validation]
    B --> C{Independent workflow}
    C --> D[AWS protected environment]
    C --> E[Azure protected environment]
    D --> F[AWS OIDC and plan]
    E --> G[Azure OIDC and plan]
```

Each plan requires:

- Explicit selection of the AWS or Azure workflow
- A `PLAN` confirmation
- A provider-specific protected GitHub environment
- Short-lived OIDC authentication
- Read-only planning permissions appropriate to the provider
- No automatic infrastructure apply or cluster deployment

## Operational continuation

After an approved plan, the production delivery lifecycle continues through:

1. Infrastructure approval and apply with separate permissions.
2. Versioned artifact publication and environment promotion.
3. Helm or GitOps-based cluster deployment.
4. Readiness, liveness, availability, latency, and error verification.
5. Progressive delivery with defined rollback thresholds.
6. Telemetry, SLO, incident-response, and recovery validation.

## Security and reliability review

- Which findings block a pull request, and how are exceptions governed?
- How is a compromised workflow prevented from assuming a deployment role?
- How are plan and apply permissions separated?
- How is the same immutable artifact promoted between environments?
- Where are image signing, provenance, and admission enforcement applied?
- Which health signals stop a rollout or initiate rollback?
