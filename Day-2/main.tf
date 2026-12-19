resource "aws_vpc" "name" {
    cidr_block = var.cidr
    tags = {
        Name = "my-vpc"
    }
  
}