# Multi-Cloud Application Platform

[![DevSecOps validation](https://github.com/oadeoy2/multi-cloud-flask/actions/workflows/devsecops.yml/badge.svg)](https://github.com/oadeoy2/multi-cloud-flask/actions/workflows/devsecops.yml)

An AWS and Azure application platform built around a shared container and Kubernetes operating contract. Provider-specific implementations preserve the identity, networking, registry, infrastructure, and operational controls native to each cloud.

Terraform defines the AWS and Azure infrastructure paths, Helm packages the workload, and GitHub Actions enforces application, container, infrastructure, and security validation. Cloud authentication uses short-lived OIDC federation rather than stored provider credentials.

## Platform capabilities

| Capability | Shared platform contract | AWS implementation | Azure implementation |
| --- | --- | --- | --- |
| Application delivery | Python service, Docker image, tests, and health endpoint | Amazon ECR | Azure Container Registry |
| Kubernetes | Helm, probes, resources, HPA, PDB, and network policy | Amazon EKS | Azure Kubernetes Service |
| Infrastructure as code | Reusable Terraform validation and review controls | VPC, IAM, EKS, ECR, Route 53 | VNet, Entra identity, AKS, ACR, Azure DNS |
| Delivery security | Gitleaks, Checkov, Trivy, protected environments, and approval boundaries | GitHub OIDC to an IAM role | GitHub OIDC to an Entra identity |
| Operations | Common health, deployment, scaling, and recovery contract | CloudWatch integration | Azure Monitor integration |

## Architecture

```mermaid
flowchart TD
    PR[Pull request] --> CI[Shared DevSecOps validation]
    CI --> ART[Versioned application artifact]
    ART --> AWS[AWS delivery workflow]
    ART --> AZ[Azure delivery workflow]
    AWS --> EKS[ECR and EKS]
    AZ --> AKS[ACR and AKS]
    EKS --> OPS[Shared operational contract]
    AKS --> OPS
```

The application contract and engineering controls remain consistent across providers. Identity, networking, managed Kubernetes, registry, infrastructure state, and operational integrations remain cloud-specific.

## Delivery model

The shared pull-request workflow validates:

- Application tests and Python compilation
- Committed-secret detection
- Read-only container startup and health verification
- Container vulnerability findings
- Infrastructure-as-code policy findings
- Helm linting and rendered Kubernetes manifests

AWS and Azure delivery are isolated in independent workflows. Both use the same reusable Terraform validation contract, while provider authentication, protected environments, variables, infrastructure plans, and approval boundaries remain separate.

The current automation validates application and infrastructure changes and produces approval-gated cloud plans. Apply, artifact promotion, cluster deployment, post-deployment verification, and rollback remain controlled stages in the delivery lifecycle.

## Engineering documentation

- [Platform engineering roadmap](docs/engineering/PLATFORM_ROADMAP.md)
- [Multi-cloud platform architecture](docs/architecture/MULTI_CLOUD_PLATFORM.md)
- [DevSecOps delivery pipeline](docs/delivery/DEVSECOPS_PIPELINE.md)
- [Platform operating model](docs/engineering/OPERATING_MODEL.md)
- [AWS Terraform](terraform/aws/)
- [Azure Terraform](terraform/azure/)
- [Shared Helm chart](helm/flask-app/)

## Delivery states

- **Implemented:** Code and configuration are present in the repository.
- **Validated:** Automated or reproducible checks confirm the implementation behaves as intended.
- **Planned:** The capability has an established design and delivery boundary but is not represented as complete.
- **Operational record:** Sanitized architecture decisions, runbooks, recovery procedures, or measured outcomes from platform operations.

## Cost and change controls

Pull-request validation does not authenticate to AWS or Azure and does not create cloud resources. Provider plans require an explicit manual request, a protected GitHub environment, and short-lived OIDC authentication. Infrastructure apply and teardown are kept behind explicit approval, cost, and verification controls.
