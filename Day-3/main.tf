 ##Create a VPC with the specified CIDR block and name tag
resource "aws_vpc" "vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "my-vpc"
    }
}
##Create a Subnet with the specified CIDR block and name tag
resource "aws_subnet" "pub-subnet" {
      vpc_id     = aws_vpc.vpc.id
      cidr_block = "10.0.0.0/24"
      availability_zone = "us-east-1a"
      tags = {
          Name = "pub-subnet"
      }
  }
#create private subnet with the specified CIDR block and name tag
resource "aws_subnet" "pri-subnet" {
      vpc_id     = aws_vpc.vpc.id
      cidr_block = "10.0.1.0/24"
      availability_zone = "us-east-1b"
      tags = {
          Name = "pri-subnet"
      }
  }

#create an internet gateway and attach it to the VPC
resource "aws_internet_gateway" "igw" {
      vpc_id = aws_vpc.vpc.id
      tags = {
          Name = "dev-igw"
      }
  }
  #create a route table and associate it with the public subnet
resource "aws_route_table" "pub-rt" {
      vpc_id = aws_vpc.vpc.id
      route {
          cidr_block = "0.0.0.0/0"
          gateway_id = aws_internet_gateway.igw.id
      }
  }
  #associate the route table with the public subnet
resource "aws_route_table_association" "pub-rt-assoc" {
      subnet_id      = aws_subnet.pub-subnet.id
      route_table_id = aws_route_table.pub-rt.id
  }
  #create a security group and allow inbound traffic on port 22 (SSH) and 80 (HTTP)
resource "aws_security_group" "sg" {
      name        = "my-sg"
      description = "Allow inbound traffic on port 22 and 80"
      vpc_id      = aws_vpc.vpc.id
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

  
  
  #create a security group for the private subnet and allow inbound traffic on port 22 (SSH) from the public subnet
resource "aws_security_group" "pri-sg" {
      name        = "pri-sg"
      description = "Allow inbound traffic on port 22 from the public subnet"
      vpc_id      = aws_vpc.vpc.id
      ingress {
          from_port   = 22
          to_port     = 22
          protocol    = "tcp"
          cidr_blocks = [aws_subnet.pub-subnet.cidr_block]
      }
      egress {
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
      }
  }
 
  
  #create an EC2 instance in the public subnet with the specified AMI and instance type
resource "aws_instance" "web" {
      ami           = "ami-077b05da33b42e8ba"
      instance_type = "t2.micro"
      subnet_id     = aws_subnet.pub-subnet.id
      vpc_security_group_ids = [aws_security_group.sg.id]
      associate_public_ip_address = true
      tags = {
          Name = "pub-instance"
      }
  }
#create an EC2 instance in the private subnet with the specified AMI and instance type
resource "aws_instance" "pri-instance" {
      ami           = "ami-077b05da33b42e8ba"
      instance_type = "t2.micro"
      subnet_id     = aws_subnet.pri-subnet.id
      vpc_security_group_ids = [aws_security_group.sg.id]
      tags = {
          Name = "pri-instance"
      }
  }
#create elastic IP and associate it with the EC2 instance
resource "aws_eip" "eip" {
      domain = "vpc"
      tags = {
          Name = "dev-eip"
      }
  }
  #create nat gateway in the public subnet and associate it with the elastic IP
  resource "aws_nat_gateway" "nat" {
      allocation_id = aws_eip.eip.id
      subnet_id     = aws_subnet.pub-subnet.id
      tags = {
          Name = "dev-nat"
      }
  }
  #create a route table for the private subnet and associate it with the NAT gateway
resource "aws_route_table" "pri-rt" {
      vpc_id = aws_vpc.vpc.id
      route {
             cidr_block     = "0.0.0.0/0"
            gateway_id = aws_nat_gateway.nat.id
        }
}
 #associate the route table with the private subnet
resource "aws_route_table_association" "pri-rt-assoc" { 
      subnet_id      = aws_subnet.pri-subnet.id
      route_table_id = aws_route_table.pri-rt.id
  }
  #create a security group for the NAT gateway and allow inbound traffic on port 80 (HTTP) and 443 (HTTPS)
resource "aws_security_group" "nat-sg" {    
      name        = "nat-sg"
      description = "Allow inbound traffic on port 80 and 443"
      vpc_id      = aws_vpc.vpc.id
      ingress {
          from_port   = 80
          to_port     = 80
          protocol    = "tcp"
          cidr_blocks = ["0.0.0.0/0"]
      }
      ingress {
          from_port   = 443
          to_port     = 443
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
  
