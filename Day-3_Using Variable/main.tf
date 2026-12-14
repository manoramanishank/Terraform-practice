
# 1. Create VPC
resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = "my-vpc"
  }
}

# 2. Create Public Subnet
resource "aws_subnet" "pub_subnet" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.public_az
  map_public_ip_on_launch = true

  tags = {
    Name = "pub-subnet"
  }
}

# 3. Create Private Subnet
resource "aws_subnet" "pri_subnet" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = var.private_az

  tags = {
    Name = "pri-subnet"
  }
}

# 4. Create Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "dev-igw"
  }
}

# 5. Create Public Route Table
resource "aws_route_table" "pub_rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-rt"
  }
}

# 6. Associate Public Route Table
resource "aws_route_table_association" "pub_rt_assoc" {
  subnet_id      = aws_subnet.pub_subnet.id
  route_table_id = aws_route_table.pub_rt.id
}

# 7. Public Security Group
resource "aws_security_group" "sg" {
  name        = "my-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.vpc.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  ingress {
    description = "HTTP"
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

  tags = {
    Name = "public-sg"
  }
}

# 8. Private Security Group
resource "aws_security_group" "pri_sg" {
  name        = "pri-sg"
  description = "Allow SSH from public subnet"
  vpc_id      = aws_vpc.vpc.id

  ingress {
    description = "SSH from public subnet"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "private-sg"
  }
}

# 9. Create Public EC2 Instance
resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.pub_subnet.id
  vpc_security_group_ids      = [aws_security_group.sg.id]
  associate_public_ip_address = true

  tags = {
    Name = "pub-instance"
  }
}

# 10. Create Private EC2 Instance
resource "aws_instance" "pri_instance" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.pri_subnet.id
  vpc_security_group_ids = [aws_security_group.pri_sg.id]

  tags = {
    Name = "pri-instance"
  }
}

# 11. Create Elastic IP
resource "aws_eip" "eip" {
  domain = "vpc"

  tags = {
    Name = "dev-eip"
  }
}

# 12. Create NAT Gateway
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.eip.id
  subnet_id     = aws_subnet.pub_subnet.id

  depends_on = [
    aws_internet_gateway.igw
  ]

  tags = {
    Name = "dev-nat"
  }
}

# 13. Create Private Route Table
resource "aws_route_table" "pri_rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }

  tags = {
    Name = "private-rt"
  }
}

# 14. Associate Private Route Table
resource "aws_route_table_association" "pri_rt_assoc" {
  subnet_id      = aws_subnet.pri_subnet.id
  route_table_id = aws_route_table.pri_rt.id
}

# 15. Output Public EC2 IP
output "public_ec2_ip" {
  value = aws_instance.web.public_ip
}

# 16. Output Private EC2 IP
output "private_ec2_ip" {
  value = aws_instance.pri_instance.private_ip
}

# 17. Output NAT Gateway ID
output "nat_gateway_id" {
  value = aws_nat_gateway.nat.id
}
