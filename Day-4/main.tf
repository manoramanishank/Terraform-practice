 resource "aws_instance" "example" {
  ami           = "ami-077b05da33b42e8ba"
  instance_type = "t2.medium"
  iam_instance_profile = "admin-ec2-1"
  tags = {
    Name = "Instance"
  }
 }
 resource "aws_security_group" "sg" {
      name        = "my-sg"
      description = "Allow inbound traffic on port 22 from the public subnet"
      vpc_id      = "vpc-0eb7efbe236d58ebc"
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
 



