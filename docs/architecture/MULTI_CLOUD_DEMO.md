# Multi-Cloud Demo Architecture

## Portfolio view

The project uses one workload and one engineering story. AWS and Azure are shown side by side only where the implementation differs.

```mermaid
flowchart TD
    PR[Pull request] --> CI[Shared DevSecOps checks]
    CI --> IMG[Versioned container image]
    IMG --> AWS[AWS implementation]
    IMG --> AZ[Azure implementation]
    AWS --> ECR[ECR and EKS]
    AZ --> ACR[ACR and AKS]
    ECR --> OPS[Shared operational contract]
    ACR --> OPS
```

## Delivery workflow

```mermaid
flowchart TD
    A[Code change] --> B[Unit and container tests]
    B --> C[Secrets and dependency scans]
    C --> D[IaC and policy scans]
    D --> E{Cloud path}
    E --> F[AWS Terraform plan]
    E --> G[Azure Terraform plan]
    F --> H[Approval gate]
    G --> H
    H --> I[Provider-specific deployment]
    I --> J[Health and rollback checks]
```

## Comparison without duplication

| Engineering concern | Shared approach | AWS implementation | Azure implementation |
| --- | --- | --- | --- |
| Container contract | One image and health endpoint | ECR | ACR |
| Kubernetes packaging | One Helm chart | EKS values and integrations | AKS values and integrations |
| CI/CD identity | GitHub OIDC and short-lived credentials | IAM role federation | Entra federated credential |
| Network boundary | Private worker nodes and controlled ingress/egress | VPC, subnets, security groups | VNet, subnets, NSGs |
| Scaling | Kubernetes resource controls and HPA | EKS node scaling | AKS node pool scaling |
| Platform telemetry | Common health, availability, and deployment signals | CloudWatch plus shared telemetry | Azure Monitor plus shared telemetry |
| Infrastructure delivery | Terraform plan, review, approval, and apply | AWS modules and state | Azure modules and state |

## Interview walkthrough

1. Begin with the business requirement: deploy the same service securely and consistently in either cloud.
2. Explain the shared application, container, Helm, testing, and security controls.
3. Select AWS or Azure based on the role and walk through that provider deeply.
4. Compare the second cloud only when the interviewer asks about portability or design differences.
5. Close with deployment safety, infrastructure health, failure handling, and cost controls.

This structure prevents a multi-cloud presentation from becoming a catalog of services. The primary story remains the engineering decisions and operational outcome.
