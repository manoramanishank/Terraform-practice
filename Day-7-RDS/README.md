# Day 7: Amazon RDS

This Terraform configuration creates a private MySQL 8.4 instance in the
default VPC in `us-east-1`. The default VPC must have subnets in at least two
Availability Zones. The security group has no inbound rules, so the database
is not reachable until access is explicitly configured.

RDS, storage, backups, and Secrets Manager can incur charges. The master
password is managed by RDS in Secrets Manager; the secret ARN is available as
a Terraform output. Keep local Terraform state secure and do not commit it.

Run `terraform init`, `terraform plan`, and `terraform apply` from this
directory using the intended AWS credentials. Use `terraform destroy` when
finished. This practice instance has no deletion protection and is deleted
without a final snapshot; destroying it permanently deletes its data.
