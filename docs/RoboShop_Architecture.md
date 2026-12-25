# RoboShop — AWS Infrastructure Architecture with Terraform

This is the architecture and implementation roadmap for an AWS DevSecOps learning project. Terraform is used to define reusable infrastructure as code; Ansible and shell scripts support configuration and operational automation.

**Environment:** dev | **AWS Region:** us-east-1 | **VPC:** roboshop-dev | **CIDR:** 10.0.0.0/16

> **Status: Implementation in progress.** These diagrams describe the target design. Infrastructure deployment and end-to-end validation have not been completed.

## 1. Infrastructure automation workflow

```mermaid
flowchart LR
    G["Git / GitHub"] --> T["Terraform<br/>Reusable modules"]
    T --> N["VPC · Subnets<br/>Routing · NAT"]
    N --> S["IAM · Security Groups"]
    S --> E["EC2 · ALB · ASG"]
    E --> A["Ansible<br/>Application configuration"]
    A --> R["RoboShop"]
    classDef git fill:#E5E7EB,stroke:#475569,color:#1E293B
    classDef tf fill:#EDE0FF,stroke:#7B42BC,color:#552591
    classDef aws fill:#FFF0D4,stroke:#DC8C20,color:#784408
    classDef config fill:#FCE4E4,stroke:#B91C1C,color:#7F1D1D
    classDef app fill:#DDF7E7,stroke:#2D9860,color:#14532D
    class G git
    class T tf
    class N,S,E aws
    class A config
    class R app
```

## 2. Application traffic flow

```mermaid
flowchart LR
    U["Customer"] --> CF["CloudFront"]
    DNS["Route 53<br/>DNS"] -.-> CF
    subgraph VPC["AWS VPC — roboshop-dev"]
        direction LR
        ALB["Public ALB"] --> FE["Frontend<br/>Nginx :80"]
        FE --> BALB["Internal ALB"]
        BALB --> SVC["Catalogue · User · Cart<br/>Shipping · Payment<br/>TCP :8080"]
        SVC -->|"Service-specific SG rules"| DB["MongoDB :27017<br/>Redis :6379<br/>MySQL :3306<br/>RabbitMQ :5672"]
    end
    CF --> ALB
    classDef edge fill:#F0E5FD,stroke:#8057C7,color:#45217C
    classDef web fill:#DDF7E7,stroke:#2D9860,color:#14532D
    classDef app fill:#DFEAFF,stroke:#3972CE,color:#173F80
    classDef db fill:#FFF0CC,stroke:#CA8B22,color:#784408
    class CF,DNS edge
    class ALB,FE web
    class BALB,SVC app
    class DB db
```

## 3. VPC network topology

```mermaid
flowchart LR
    Internet["Internet"] --> IGW["roboshop-dev-igw"]
    subgraph VPC["roboshop-dev | 10.0.0.0/16"]
        direction LR
        subgraph PUB["Public tier"]
            direction TB
            PA["roboshop-dev-public-a<br/>10.0.1.0/24 · us-east-1a<br/>Bastion · NAT · Frontend"]
            PB["roboshop-dev-public-b<br/>10.0.2.0/24 · us-east-1b<br/>Frontend"]
        end
        subgraph PVT["Private application tier"]
            direction TB
            AA["roboshop-dev-private-a<br/>10.0.11.0/24 · us-east-1a"]
            AB["roboshop-dev-private-b<br/>10.0.12.0/24 · us-east-1b"]
        end
        subgraph DBS["Database tier"]
            direction TB
            DA["roboshop-dev-database-a<br/>10.0.21.0/24 · us-east-1a<br/>MongoDB · Redis"]
            DB["roboshop-dev-database-b<br/>10.0.22.0/24 · us-east-1b<br/>MySQL · RabbitMQ"]
        end
        PUB -->|"Allowed app traffic"| PVT
        PVT -->|"Allowed database traffic"| DBS
    end
    IGW --> PUB
    classDef edge fill:#F0E5FD,stroke:#8057C7,color:#45217C
    classDef public fill:#DDF7E7,stroke:#2D9860,color:#14532D
    classDef private fill:#DFEAFF,stroke:#3972CE,color:#173F80
    classDef database fill:#FFF0CC,stroke:#CA8B22,color:#784408
    class Internet,IGW edge
    class PA,PB public
    class AA,AB private
    class DA,DB database
```

The subnet locations are a planned lab layout. Both load balancers are intended to span two Availability Zones. Actual component placement, application replica counts, and data-service redundancy will be finalized during implementation.

### Planned route tables

| Name | Associated subnets | VPC route | Default IPv4 route |
|---|---|---|---|
| roboshop-dev-public-rt | public-a, public-b | 10.0.0.0/16 → local | 0.0.0.0/0 → IGW |
| roboshop-dev-private-rt | private-a, private-b | 10.0.0.0/16 → local | 0.0.0.0/0 → NAT Gateway |
| roboshop-dev-database-rt | database-a, database-b | 10.0.0.0/16 → local | 0.0.0.0/0 → NAT Gateway |

```mermaid
flowchart LR
    P["Private / DB instances"] --> N["Public NAT Gateway<br/>Elastic IP"]
    N --> I["Internet Gateway"]
    I --> E["Internet<br/>Package downloads and updates"]
    classDef source fill:#DFEAFF,stroke:#3972CE,color:#173F80
    classDef gateway fill:#DDF7E7,stroke:#2D9860,color:#14532D
    classDef external fill:#F0E5FD,stroke:#8057C7,color:#45217C
    class P source
    class N,I gateway
    class E external
```

The learning environment plans one zonal NAT Gateway to limit costs. For production availability, evaluate per-AZ NAT routing or suitable managed alternatives, restricted egress, redundant application instances and replicated data services. A NAT Gateway does not permit unsolicited internet ingress to private instances.

## 4. Terraform implementation roadmap

```mermaid
flowchart LR
    A["01–05<br/>VPC · IGW · Six subnets<br/>Code under review"] --> B["06<br/>Route Tables<br/>Current milestone"]
    B --> C["07–11<br/>Associations · EIP · NAT<br/>Routes · Peering"]
    C --> D["12–15<br/>Outputs · SSM<br/>Security Groups · Rules"]
    D --> E["16–20<br/>Bastion · Database<br/>Backend ALB · Apps · ASG"]
    E --> F["21–22<br/>Frontend · Public ALB<br/>Route 53 · CloudFront"]
    classDef written fill:#DDF7E7,stroke:#2D9860,color:#14532D
    classDef current fill:#DFEAFF,stroke:#1755B7,stroke-width:3px,color:#173F80
    classDef planned fill:#EDF1F7,stroke:#8A9AB1,color:#354861
    class A written
    class B current
    class C,D,E,F planned
```

| Step | Component | Status |
|---:|---|---|
| 01 | VPC | Code written |
| 02 | Internet Gateway | Code written |
| 03 | Public subnets | Code written |
| 04 | Private subnets | Code under review |
| 05 | Database subnets | Code under review |
| 06 | Route tables | Current milestone |
| 07 | Route table associations | Planned |
| 08 | Elastic IP | Planned |
| 09 | NAT Gateway | Planned |
| 10 | Routes | Planned |
| 11 | VPC peering | Planned |
| 12 | Module outputs | VPC ID output written; more planned |
| 13 | SSM Parameter Store | Planned |
| 14 | Security groups | Planned |
| 15 | Security-group rules | Planned |
| 16 | Bastion and IAM | Planned |
| 17 | Database services | Planned |
| 18 | Internal backend ALB | Planned |
| 19 | Application services | Planned |
| 20 | Auto Scaling | Planned |
| 21 | Frontend and public ALB | Planned |
| 22 | Route 53 and CloudFront | Planned |

## 5. Reusable Terraform module

```text
terraform/terraform-aws-vpc/
├── variable.tf    # Typed inputs and subnet definitions
├── locals.tf      # Shared resource naming
├── data.tf        # Data source placeholder
├── vpc.tf         # AWS infrastructure resources
└── outputs.tf     # The VPC ID for downstream modules
```

The module uses typed maps of subnet objects, `for_each` for stable logical keys, resource references for dependencies, and a shared naming convention. The intended next phase is to expose subnet IDs and publish infrastructure IDs through SSM Parameter Store for separate Terraform root modules.

**Validation:** Static source review only. Run formatting and Terraform validation before planning or applying. The planned architecture is not a claim of a deployed or production-ready system.
