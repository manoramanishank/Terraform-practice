
### different cidr same ports 
resource "aws_security_group" "example1" {
  name        = "example-sg1"
  description = "Example security group"
  vpc_id      = "vpc-057e10b9af16fb1e8" # Replace with your VPC ID

  ingress = [
    
    for cidr in ["10.0.0.0/24", "10.0.1.0/24", "10.0.2.0/24"] : {
      description      = "inbound rules"
      from_port        = 3306
      to_port          = 3306
      protocol         = "tcp"
      cidr_blocks      = [cidr]
      ipv6_cidr_blocks = []
      prefix_list_ids  = []
      security_groups  = []
      self             = false
    }
  ]


 egress = [
  {
    description      = "outbound rules"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    security_groups  = []
    self             = false
  }
]
}
