# Cloud Engineering Interview Portfolio

This portfolio turns one small containerized application into a set of focused AWS and Azure infrastructure demonstrations. The application stays constant so each walkthrough can concentrate on cloud architecture, infrastructure automation, security controls, delivery, Kubernetes, and operations.

## Design principle

The portfolio uses a shared core with separate provider paths:

| Shared foundation | AWS path | Azure path |
| --- | --- | --- |
| Flask API, Docker image, Helm chart, tests, security scanning, policy checks, and interview narrative | VPC, EKS, ECR, IAM/OIDC, AWS load balancing, CloudWatch integration | VNet, AKS, ACR, Entra workload identity/OIDC, Azure load balancing, Azure Monitor integration |

The AWS and Azure implementations demonstrate equivalent engineering outcomes without pretending the services are identical.

## Demonstration roadmap

| Demo | Interview capability | Initial evidence |
| --- | --- | --- |
| DevSecOps pipeline | Secure CI/CD and delivery controls | Validation, tests, secret scanning, IaC scanning, image scanning, cloud plan gates |
| Terraform environments | Reusable IaC, state, promotion, and drift | Common conventions with provider-specific modules and environment examples |
| Kubernetes platform | Deployment, scaling, resilience, and safe releases | Helm, health probes, resources, HPA, PDB, and network policy |
| Cloud identity | Short-lived CI/CD and workload authentication | AWS IAM federation and Azure federated identity examples |
| Cloud networking | Secure ingress, private workloads, egress, and DNS | AWS VPC and Azure VNet architecture walkthroughs |
| Infrastructure operations | Monitoring, alerting, runbooks, and remediation | Provider-native telemetry plus a shared operational contract |

## How to navigate

- [Multi-cloud architecture](../docs/architecture/MULTI_CLOUD_DEMO.md)
- [Interview practice map](../docs/interview-prep/README.md)
- [Application](../app/)
- [AWS Terraform](../terraform/aws/)
- [Azure Terraform](../terraform/azure/)
- [Shared Helm chart](../helm/flask-app/)

## Evidence labels

Every portfolio item will use one of these labels:

- **Verified:** executed successfully with reproducible evidence.
- **Reference implementation:** technically complete example that may require credentials or cloud resources to execute.
- **Planned:** design or preparation material that has not yet been implemented.
- **Professional case study:** sanitized explanation of real work, separate from this lab implementation.

## Current focus

The first slice is the DevSecOps workflow. It will validate the shared application once, then evaluate AWS and Azure infrastructure in separate, easy-to-explain jobs. Cloud deployment remains approval-gated and disabled by default.
