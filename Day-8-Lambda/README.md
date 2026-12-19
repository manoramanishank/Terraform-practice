# Day 7: Amazon RDS

This Terraform configuration manages a private MySQL 8.4 primary and a
same-region read replica in the default VPC in `us-east-1`. The default VPC
must have subnets in at least two Availability Zones. The security group has
no inbound rules, so neither database is reachable until access is explicitly
configured.

The primary and replica endpoints are available as Terraform outputs. Replica
instances add ongoing RDS and storage charges. Keep local Terraform state
secure and do not commit it.

Run `terraform init`, `terraform plan`, and `terraform apply` from this
directory using the intended AWS credentials. Use `terraform destroy` when
finished. These instances have no deletion protection and are deleted without
a final snapshot; destroying them permanently deletes their data.
