# Multi-Cloud Platform Architecture

## Platform model

The platform uses one application and Kubernetes operating contract with separate AWS and Azure implementations where provider capabilities and security boundaries differ.

```mermaid
flowchart TD
    PR[Pull request] --> CI[Shared DevSecOps validation]
    CI --> ART[Approved application artifact]
    ART --> AWS[AWS delivery workflow]
    ART --> AZ[Azure delivery workflow]
    AWS --> EKS[ECR and EKS path]
    AZ --> AKS[ACR and AKS path]
    EKS --> OPS[Shared operational contract]
    AKS --> OPS
```

## Delivery architecture

```mermaid
flowchart TD
    A[Code change] --> B[Shared tests and security scans]
    B --> C[Container and Helm validation]
    C --> D{Provider path}
    D --> E[AWS Terraform validation]
    D --> F[Azure Terraform validation]
    E --> G[AWS protected environment]
    F --> H[Azure protected environment]
    G --> I[AWS plan through OIDC]
    H --> J[Azure plan through OIDC]
```

The repository implements shared pull-request validation and independent, approval-gated AWS and Azure infrastructure planning. Provider-specific apply, artifact promotion, deployment verification, and rollback are controlled continuation stages in the platform delivery lifecycle.

## Shared contract and provider boundaries

| Engineering concern | Shared platform contract | AWS implementation | Azure implementation |
| --- | --- | --- | --- |
| Container | One image contract and health endpoint | Amazon ECR | Azure Container Registry |
| Kubernetes packaging | One Helm chart | EKS values and integrations | AKS values and integrations |
| CI/CD identity | No cloud credentials in shared validation | GitHub OIDC to an IAM role | GitHub OIDC to an Entra identity |
| Network boundary | Private worker nodes and controlled ingress and egress | VPC, subnets, security groups | VNet, subnets, NSGs |
| Scaling | Kubernetes resource controls and HPA | EKS node scaling | AKS node-pool scaling |
| Platform telemetry | Common health, availability, and deployment signals | CloudWatch integration | Azure Monitor integration |
| Infrastructure delivery | Reusable Terraform validation contract | AWS validation and approval-gated plan | Azure validation and approval-gated plan |

## Architecture review sequence

1. Establish the requirement for a consistent application delivery contract across AWS and Azure.
2. Validate application, container, Kubernetes, and security controls once.
3. Reuse the Terraform validation contract without combining provider credentials or permissions.
4. Preserve independent identity, environment, state, plan, and approval boundaries for each provider.
5. Promote the same approved artifact through provider-specific delivery stages.
6. Verify workload health, scaling, telemetry, rollback behavior, and cost controls after deployment.

The design prioritizes repeatability and operational consistency without treating AWS and Azure services as interchangeable.
