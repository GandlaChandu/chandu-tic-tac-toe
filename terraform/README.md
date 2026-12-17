# Terraform: chandu-tic-tac-toe on AWS

Reusable modules plus a root configuration that deploys the Dockerised app to EC2.

| Module | Creates |
|---|---|
| `modules/vpc` | VPC and (optional) internet gateway |
| `modules/subnets` | Public/private subnets across AZs, route tables and associations |
| `modules/security_group` | Security group with list-driven ingress rules and optional all-egress |
| `modules/ec2` | EC2 instance (latest Ubuntu 24.04 by default, IMDSv2, encrypted gp3 root) |

The root config builds a VPC (`10.20.0.0/16`) with 2 public and 2 private subnets, a security
group allowing SSH (22) and HTTP (80), and a `t3.micro` instance whose user data installs Docker,
builds the image from this repo, and runs it on port 80.

## Usage

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars   # optional overrides
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

`key_name` must reference an existing EC2 key pair in the region. Outputs include `app_url`
and `ssh_command`. Remove everything with `terraform destroy`.

## Using a module elsewhere

```hcl
module "sg" {
  source = "github.com/GandlaChandu/chandu-tic-tac-toe//terraform/modules/security_group"

  name   = "my-app"
  vpc_id = "vpc-123"
  ingress_rules = [
    { description = "HTTPS", protocol = "tcp", from_port = 443, to_port = 443, cidr_blocks = ["0.0.0.0/0"] },
  ]
}
```
