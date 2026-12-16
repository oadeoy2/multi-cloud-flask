# Platform Engineering Operating Model

The platform is organized around reusable delivery contracts, provider-specific security boundaries, and measurable operational outcomes.

## Capability domains

| Domain | Platform capability | Engineering question |
| --- | --- | --- |
| Application delivery | Shared testing, container, health, and artifact contract | Can the same approved artifact move safely through each environment? |
| Infrastructure as code | AWS and Azure Terraform paths | Are modules, state, promotion, drift, and recovery controlled? |
| Cloud networking | VPC and VNet request paths | Are ingress, private workloads, egress, DNS, and security boundaries explicit? |
| Kubernetes | Shared Helm deployment contract | Can workloads deploy, scale, upgrade, and recover consistently? |
| Cloud identity | OIDC and workload identity | Are long-lived credentials eliminated and permissions least-privileged? |
| Reliability | Health, scaling, rollback, and recovery | Does the platform detect failure and prove recovery? |
| Infrastructure operations | Telemetry, SLOs, alerts, and runbooks | Can teams determine platform health and act on meaningful signals? |

## Design principles

1. Validate shared application and Kubernetes controls once.
2. Keep provider identities, state, environments, and approvals independent.
3. Promote immutable artifacts instead of rebuilding per environment.
4. Separate plan and apply permissions.
5. Treat health verification and rollback as delivery stages.
6. Record implemented, validated, planned, and operational capabilities precisely.

## Provider selection

The delivery contract is shared, but identity, networking, managed Kubernetes, registry, DNS, and operational integrations remain provider-specific. AWS and Azure implementations are therefore reviewed independently rather than mixed within a single deployment job.

## Delivery lifecycle

1. Shared application and security validation
2. Provider-specific Terraform validation
3. Protected infrastructure plan
4. Approved infrastructure apply
5. Artifact publication and promotion
6. Kubernetes deployment and progressive rollout
7. Health and SLO verification
8. Rollback or continued promotion
9. Operational evidence and recovery review

## Engineering record

Repository documentation distinguishes:

- Personally implemented engineering work
- Collaborative platform and application-team work
- Code and configuration present in the repository
- Capabilities validated through automated or reproducible checks
- Planned extensions that are not represented as complete
- Sanitized operational decisions, runbooks, and recovery outcomes
