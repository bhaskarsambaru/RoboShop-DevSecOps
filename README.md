# RoboShop — AWS Infrastructure Automation with Terraform & Ansible

A hands-on AWS DevSecOps portfolio project focused on provisioning reusable, modular cloud infrastructure using Terraform (Infrastructure as Code) and automating application configuration with Ansible.

**Project status:** Implementation in progress | **AWS region:** `us-east-1` | **Environment:** `dev`

## Project objective

Build an end-to-end three-tier RoboShop infrastructure, from network provisioning to application deployment, using version-controlled, repeatable infrastructure and configuration code.

## Target architecture

```mermaid
flowchart LR
    G["GitHub"] --> T["Terraform<br/>Reusable modules"]
    T --> V["AWS VPC<br/>Public · Private · DB"]
    V --> S["Security Groups<br/>IAM"]
    S --> E["EC2 · ALB · ASG"]
    E --> A["Ansible"]
    A --> R["RoboShop"]
    classDef git fill:#E5E7EB,stroke:#475569,color:#1E293B
    classDef tf fill:#EDE0FF,stroke:#7B42BC,color:#552591
    classDef aws fill:#FFF0D4,stroke:#DC8C20,color:#784408
    classDef config fill:#FCE4E4,stroke:#B91C1C,color:#7F1D1D
    classDef app fill:#DDF7E7,stroke:#2D9860,color:#14532D
    class G git
    class T tf
    class V,S,E aws
    class A config
    class R app
```

[View full AWS architecture, subnet CIDRs, route tables and implementation roadmap](docs/RoboShop_Architecture.md).

## Terraform implementation

| Component | Status |
|---|---|
| Reusable VPC module and naming convention | Code written |
| VPC and Internet Gateway | Code written |
| Six subnets across two Availability Zones | Code under review |
| VPC ID output | Code written |
| Route tables and associations | Current milestone / planned |
| NAT, routing, VPC peering and SSM | Planned |
| IAM, security groups and bastion | Planned |
| Database, application and frontend deployment | Planned |
| Load balancing, Auto Scaling, DNS and CloudFront | Planned |

The module uses typed variables, maps of subnet objects, `for_each`, locals, outputs and implicit resource dependencies. AWS resources are not yet verified as deployed. Terraform validation, deployment tests and troubleshooting notes will be added as implementation proceeds.

## Tools

- **Terraform** — Infrastructure provisioning and reusable modules
- **AWS** — Cloud infrastructure and networking
- **Ansible** — Configuration management
- **Shell scripting** — Operational automation
- **Git and GitHub** — Version control and documentation

## Repository structure

- [Terraform](terraform/) — AWS infrastructure code
- [Reusable VPC module](terraform/terraform-aws-vpc/) — Network infrastructure
- [Ansible](ansible/) — Configuration management
- [Architecture documentation](docs/RoboShop_Architecture.md) — Design and roadmap

## Engineering approach

- Keep infrastructure code modular, reusable and environment-aware.
- Separate public, private application and database network tiers.
- Use component-specific security groups, least-privilege IAM and restricted administrative access.
- Review Terraform plans, validate configuration and document troubleshooting before declaring a milestone complete.
- Integrate infrastructure and configuration management progressively.
