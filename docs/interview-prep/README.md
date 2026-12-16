# Cloud and Infrastructure Interview Practice

The portfolio supports Cloud Engineer, Cloud Infrastructure Engineer, Cloud Automation Engineer, DevOps Engineer, and Platform Engineer interviews. Observability is treated as an operating capability rather than the primary role identity.

## Practice modules

| Module | Visual or demo | Core questions |
| --- | --- | --- |
| Cloud-engineer introduction | Three-slide career overview | Who are you, what do you own, and what differentiates you? |
| Secure delivery | DevSecOps workflow | How do changes move safely from pull request to production? |
| Infrastructure as code | AWS and Azure Terraform paths | How do you structure modules, state, environments, review, and recovery? |
| Cloud networking | VPC/VNet request flow | How do ingress, private workloads, egress, DNS, and security boundaries work? |
| Kubernetes platform | Shared Helm deployment | How do you deploy, scale, upgrade, and troubleshoot workloads? |
| Cloud identity | OIDC and workload identity | How do you avoid long-lived credentials and apply least privilege? |
| Reliability | Health, scaling, rollback, and recovery flow | How do you design for failure and prove recovery? |
| Infrastructure operations | Health signals and runbooks | How do you know the platform is working after deployment? |

## Three practice depths

Each module will be practiced at three levels:

1. **90 seconds:** problem, ownership, approach, and result.
2. **Five minutes:** architecture, implementation decisions, and operational outcome.
3. **Technical deep dive:** failure modes, tradeoffs, security, troubleshooting, and alternatives.

## Cloud selection rule

For an AWS-focused role, present AWS as the main implementation and use Azure as a short comparison. For an Azure-focused role, reverse the order. Do not alternate between providers sentence by sentence.

A useful transition is:

> The delivery pattern is shared, but identity, networking, managed Kubernetes, and operational integrations remain cloud-specific. I can walk through the AWS or Azure implementation in more depth.

## Evidence discipline

Interview answers must distinguish:

- Real professional work and personal ownership
- Collaborative work with infrastructure or application teams
- Code implemented and verified in this repository
- Reference patterns not yet deployed
- Conceptual alternatives

The lab is supporting evidence. It does not replace or inflate professional experience.

## First practice sequence

1. Cloud-engineer introduction
2. DevSecOps pipeline
3. Terraform delivery and state
4. AWS infrastructure walkthrough
5. Azure infrastructure walkthrough
6. Kubernetes deployment and scaling
7. Networking and identity
8. Failure recovery and operations
