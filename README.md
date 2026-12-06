# Terraform AWS Three-Tier Architecture Modules

Reusable, production-minded **Terraform modules for a 3-tier architecture on AWS**
(web/ALB tier, application tier, database tier). Use them from any root configuration via a Git source.

Example consumer repo: [terraform-aws-three-tier-architecture-example](https://github.com/YOUR_GITHUB_USER/terraform-aws-three-tier-architecture-example)

## Architecture

```mermaid
flowchart TB
    user([Internet users])

    subgraph vpc["VPC (module: vpc)"]
        direction TB
        igw[Internet Gateway]

        subgraph pub["Public subnets, 2 AZs"]
            alb["Application Load Balancer<br/>(module: alb)"]
            nat["NAT Gateway"]
        end

        subgraph app["Private app subnets, 2 AZs"]
            asg["Auto Scaling Group, EC2 + SSM<br/>(module: compute)"]
        end

        subgraph db["Private DB subnets, 2 AZs (no internet route)"]
            rds[("RDS, encrypted<br/>(module: rds)")]
        end
    end

    secrets[/"Secrets Manager<br/>DB master password"/]

    user -->|"HTTP/HTTPS"| igw --> alb
    alb -->|"app port"| asg
    asg -->|"DB port"| rds
    asg -.->|"outbound via"| nat -.-> igw
    rds -.-> secrets

    sg["module: security-groups<br/>ALB SG → App SG → DB SG"]
    sg -.- alb
    sg -.- asg
    sg -.- rds
```

## Modules

| Module | Path | What it builds |
|---|---|---|
| VPC | `modules/vpc` | VPC, 3 subnet tiers across AZs, IGW, NAT (single or per-AZ), route tables |
| Security groups | `modules/security-groups` | ALB → app → DB chained SGs, least privilege |
| ALB | `modules/alb` | Application Load Balancer, target group, HTTP listener |
| Compute | `modules/compute` | Launch template (IMDSv2, encrypted gp3), ASG, CPU target scaling, SSM role |
| RDS | `modules/rds` | Encrypted RDS, subnet group, password managed by Secrets Manager |

## Usage

```hcl
module "vpc" {
  source = "git::https://github.com/YOUR_GITHUB_USER/terraform-aws-three-tier-architecture-modules.git//modules/vpc?ref=v1.0.0"

  name                = "demo"
  azs                 = ["ap-southeast-2a", "ap-southeast-2b"]
  public_subnet_cidrs = ["10.0.0.0/24", "10.0.1.0/24"]
  app_subnet_cidrs    = ["10.0.10.0/24", "10.0.11.0/24"]
  db_subnet_cidrs     = ["10.0.20.0/24", "10.0.21.0/24"]
}
```

Always pin `?ref=` to a release tag.

## Best practices baked in

- Subnet tiers isolated; DB tier has no internet route
- Security groups reference each other, not CIDRs
- IMDSv2 required, EBS and RDS encrypted, no SSH (SSM Session Manager)
- RDS master password managed by Secrets Manager, never in state
- Safe prod toggles: `single_nat_gateway`, `multi_az`, `deletion_protection`

## Releasing

```bash
git tag v1.0.0 && git push origin v1.0.0
```

## License

MIT
