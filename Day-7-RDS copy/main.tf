terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default_vpc" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_subnet" "default_vpc" {
  for_each = toset(data.aws_subnets.default_vpc.ids)
  id       = each.value
}

resource "aws_db_subnet_group" "day_7" {
  name        = "day-7-rds"
  description = "Subnets for the Day 7 RDS instance in the default VPC"
  subnet_ids  = data.aws_subnets.default_vpc.ids

  lifecycle {
    precondition {
      condition = length(toset([
        for subnet in values(data.aws_subnet.default_vpc) : subnet.availability_zone
      ])) >= 2
      error_message = "The default VPC must have subnets in at least two Availability Zones for RDS."
    }
  }
}

resource "aws_security_group" "day_7" {
  name        = "day-7-rds"
  description = "Private access for the Day 7 RDS instance"
  vpc_id      = data.aws_vpc.default.id
}

resource "aws_db_instance" "day_7" {
  identifier                  = "day-7-rds"
  engine                      = "mysql"
  engine_version              = "8.4"
  instance_class              = "db.t4g.micro"
  allocated_storage           = 20
  storage_type                = "gp3"
  storage_encrypted           = true
  db_name                     = "dev"
  username                    = "admin"
  #manage_master_user_password = true
  password="admin1234"
  db_subnet_group_name    = aws_db_subnet_group.day_7.name
  vpc_security_group_ids  = [aws_security_group.day_7.id]
  publicly_accessible     = false
  multi_az                = false
  backup_retention_period = 1
  deletion_protection     = false
  skip_final_snapshot     = true
}

output "db_endpoint" {
  description = "Private MySQL endpoint for the Day 7 RDS instance."
  value       = aws_db_instance.day_7.address
}

output "master_secret_arn" {
  description = "ARN of the RDS-managed Secrets Manager master credential."
  value       = aws_db_instance.day_7.master_user_secret[0].secret_arn
}
