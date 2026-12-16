# Platform Engineering Roadmap

This repository implements a shared application and Kubernetes contract across AWS and Azure while keeping provider identity, networking, infrastructure, registry, and operational integrations independent.

## Platform structure

| Shared contract | AWS implementation | Azure implementation |
| --- | --- | --- |
| Python service, Docker image, Helm chart, tests, security scanning, policy checks, and delivery controls | VPC, EKS, ECR, IAM/OIDC, AWS load balancing, Route 53, and CloudWatch integration | VNet, AKS, ACR, Entra identity/OIDC, Azure load balancing, Azure DNS, and Azure Monitor integration |

The implementations target equivalent engineering outcomes without treating provider services as identical.

## Capability roadmap

| Capability | Engineering outcome | Implementation scope |
| --- | --- | --- |
| Shared DevSecOps controls | Consistent validation before provider access | Tests, secret detection, image health verification, vulnerability findings, policy findings, and Helm validation |
| Terraform delivery | Reusable infrastructure validation with isolated provider boundaries | Common validation contract with separate AWS and Azure plans, identities, environments, and state |
| Kubernetes platform | Workload deployment, scaling, resilience, and safe releases | Helm, probes, resources, HPA, PDB, and network policy |
| Cloud identity | Short-lived CI/CD and workload authentication | AWS IAM federation and Azure Entra federated identity |
| Cloud networking | Private workload placement and controlled traffic paths | VPC/VNet, subnets, load balancing, DNS, ingress, egress, and security policy |
| Platform operations | Measurable health and recovery | Provider telemetry, shared service signals, SLOs, alerts, runbooks, rollback, and recovery verification |

## Documentation

- [Multi-cloud platform architecture](../architecture/MULTI_CLOUD_PLATFORM.md)
- [DevSecOps delivery pipeline](../delivery/DEVSECOPS_PIPELINE.md)
- [Platform operating model](OPERATING_MODEL.md)
- [AWS Terraform](../../terraform/aws/)
- [Azure Terraform](../../terraform/azure/)
- [Shared Helm chart](../../helm/flask-app/)

## Delivery states

Every capability is assigned one of the following states:

- **Implemented:** code and configuration are present.
- **Validated:** automated or reproducible checks confirm intended behavior.
- **Planned:** the architecture and delivery boundary are established, but completion is not claimed.
- **Operational record:** sanitized decisions, runbooks, failure analysis, or recovery outcomes support the platform design.

The roadmap is intentionally capability-driven. New components are added when they strengthen delivery safety, security, reliability, or operational clarity.
