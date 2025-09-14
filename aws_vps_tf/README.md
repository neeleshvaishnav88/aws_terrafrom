# AWS VPC + EC2 (Nginx) with Terraform

This Terraform project provisions a minimal public VPC network and a single Ubuntu EC2 instance with Nginx installed.

## What it creates
- VPC (`10.0.0.0/16`)
- Public subnet (`10.0.1.0/24`) with public IPs on launch
- Internet Gateway and a Route Table with a default route to the IGW
- Security Group:
  - Egress: all traffic to anywhere
  - Ingress: SSH (22) and HTTP (80)
- EC2 instance (`t2.micro`) in the public subnet
  - Installs and enables Nginx via `user_data`
  - Associates the Security Group
  - Uses your provided SSH key pair

## Prerequisites
- Terraform installed
- An AWS account and credentials configured (e.g., via `aws configure`)
- An SSH key pair on your local machine

## Files of interest
- `provider.tf`: AWS provider and region
- `vpc.tf`: VPC and public subnet
- `network.tf`: Internet Gateway, Route Table, association, and Security Group
- `ec2.tf`: EC2 instance and key pair
- `variables.tf`: input variables (region, AMI map, SSH key paths, etc.)
- `ami.tf`: data source for latest Ubuntu 22.04 AMI (optional if you switch `ec2.tf` to use it)
- `.gitignore`: ignores Terraform state, plans, and local files

## Configuration
Update variables in `variables.tf` or provide a `terraform.tfvars`.

Common variables:
- `AWS_REGION` (string): AWS region, default `us-east-1`
- `AMI` (map(string)): AMI IDs by region (currently used). Alternatively use `data.aws_ami.ubuntu.id` from `ami.tf`.
- `PUBLIC_KEY_PATH` (string): path to your public key, e.g. `C:\Users\<you>\.ssh\id_ed25519.pub`
- `PRIVATE_KEY_PATH` (string): path to your private key, e.g. `C:\Users\<you>\.ssh\id_ed25519`
- `EC2_USER` (string): default SSH user for your AMI
- `allowed_ssh_cidr` (string or list(string), depending on how you implement): your IP/CIDR allowed for SSH

Example `terraform.tfvars`:
```hcl
AWS_REGION       = "us-east-1"
PUBLIC_KEY_PATH  = "C:\\Users\\<you>\\.ssh\\id_ed25519.pub"
PRIVATE_KEY_PATH = "C:\\Users\\<you>\\.ssh\\id_ed25519"
EC2_USER         = "ubuntu"
# If variable is a single string
allowed_ssh_cidr = "203.0.113.10/32"
# If variable is a list(string), instead use:
# allowed_ssh_cidr = ["203.0.113.10/32"]
```

## Usage (PowerShell)
From the project directory:

```powershell
terraform init
terraform fmt
terraform validate
terraform plan -out plan.out
terraform apply plan.out
```

After apply, find the public IP of the instance in the AWS console or add an output:
```hcl
output "web_public_ip" {
  value = aws_instance.web1.public_ip
}
```
Then:
```powershell
terraform output web_public_ip
```

Verify Nginx:
- Visit `http://<public-ip>/`
- SSH (if allowed): `ssh -i <private-key> <EC2_USER>@<public-ip>`

## Destroy
```powershell
terraform destroy
```

## Security notes / best practices
- Restrict SSH ingress to your IP (`allowed_ssh_cidr`), not `0.0.0.0/0`.
- Do not commit state files or private keys (.gitignore is set accordingly).
- Consider replacing the hardcoded AMI map with the Ubuntu AMI data source (`ami.tf`) and reference it from `ec2.tf`.
- Consider removing the `connection` block in `ec2.tf` if you are not using provisioners.
- For production: use ALB + Target Group, IMDSv2, SSM Session Manager, and parameterize CIDRs, tags, and instance types.
