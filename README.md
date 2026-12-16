# AWS and Azure Cloud Engineering Portfolio

[![DevSecOps validation](https://github.com/oadeoy2/multi-cloud-flask/actions/workflows/devsecops.yml/badge.svg)](https://github.com/oadeoy2/multi-cloud-flask/actions/workflows/devsecops.yml)

A practical cloud and infrastructure engineering portfolio built around one containerized Flask service. The shared workload keeps the demonstration focused on engineering decisions while AWS and Azure retain separate identity, networking, Kubernetes, registry, and operational integrations.

> **Current status:** Reference implementation under active validation. Documentation distinguishes implemented code, verified evidence, planned work, and sanitized professional case studies.

## What this demonstrates

| Capability | Shared foundation | AWS path | Azure path |
| --- | --- | --- | --- |
| Application delivery | Python, Docker, tests, health checks | ECR | ACR |
| Kubernetes | Helm, probes, resources, HPA, PDB, network policy | EKS | AKS |
| Infrastructure as code | Terraform validation and review | VPC, IAM, EKS | VNet, Entra identity, AKS |
| CI/CD security | Gitleaks, Checkov, Trivy, approval boundaries | GitHub OIDC to IAM role | GitHub OIDC to Entra identity |
| Operations | Shared health and deployment contract | CloudWatch integration planned | Azure Monitor integration planned |

## Architecture

```mermaid
flowchart TD
    PR[Pull request] --> CI[Shared DevSecOps validation]
    CI --> IMG[Versioned container image]
    IMG --> AWS[AWS implementation]
    IMG --> AZ[Azure implementation]
    AWS --> ECR[ECR and EKS]
    AZ --> ACR[ACR and AKS]
    ECR --> OPS[Shared operational contract]
    ACR --> OPS
```

The project does not alternate between clouds at every step. The application and engineering controls are shared; provider-specific implementation is explained only where it differs.

## DevSecOps workflow

Pull requests validate:

- Application tests and Python compilation
- Committed-secret detection
- Read-only container startup and health verification
- Container vulnerability findings
- Independent AWS and Azure Terraform formatting and validation
- Infrastructure-as-code findings
- Helm linting and manifest rendering

Cloud plans are deliberately separate. The manual plan workflow requires a selected cloud, explicit confirmation, a protected GitHub environment, and short-lived OIDC authentication. It never applies infrastructure automatically.

## Explore

- [Portfolio roadmap](portfolio/README.md)
- [Multi-cloud architecture](docs/architecture/MULTI_CLOUD_DEMO.md)
- [DevSecOps pipeline walkthrough](docs/demos/DEVSECOPS_PIPELINE.md)
- [Cloud interview practice map](docs/interview-prep/README.md)
- [AWS Terraform](terraform/aws/)
- [Azure Terraform](terraform/azure/)
- [Shared Helm chart](helm/flask-app/)

## Evidence labels

- **Verified:** Executed successfully with reproducible evidence.
- **Reference implementation:** Technically complete example that may require credentials or cloud resources.
- **Planned:** Design or preparation material not yet implemented.
- **Professional case study:** Sanitized explanation of real work, kept separate from the lab.

## Cost and safety boundary

The default pull-request workflow does not authenticate to AWS or Azure and does not create cloud resources. Optional plan workflows are manual and approval-gated. Infrastructure apply and teardown demonstrations will be added only with explicit cost limits and verification steps.
