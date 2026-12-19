 resource "aws_instance" "example" {
  ami           = "ami-077b05da33b42e8ba"
  instance_type = "t2.medium"
  tags = {
    Name = "Instance"
  }
 }
 resource "aws_security_group" "sg" {
      name        = "my-sg"
      description = "Allow inbound traffic on port 22 from the public subnet"
      vpc_id      = "vpc-06714666864d2cbcc"
      ingress {
          from_port   = 22
          to_port     = 22
          protocol    = "tcp"
          cidr_blocks = ["0.0.0.0/0"]
      }
      ingress {
          from_port   = 80
          to_port     = 80
          protocol    = "tcp"
          cidr_blocks = ["0.0.0.0/0"]
      }
      egress {
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
      }
  }

  
 



