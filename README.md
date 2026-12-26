# Terraform AWS Infrastructure

Dev environment for the GitOps CI/CD platform.

Creates (only when `terraform apply` is run later):
- VPC with 2 public and 2 private subnets
- Internet Gateway and public route table
- IAM roles for EKS cluster and worker nodes
- Amazon EKS cluster and managed node group

## Safe commands (no AWS cost)

```bash
cd envs/dev
terraform init -backend=false
terraform fmt -check
terraform validate
```

## Do not run yet

`terraform apply` creates billable EKS, EC2 nodes, and related resources.
Run it only for a short planned demo, then run `terraform destroy`.
