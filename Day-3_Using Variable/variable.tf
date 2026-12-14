
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.0.0/24"
}

variable "private_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "public_az" {
  default = "us-east-1a"
}

variable "private_az" {
  default = "us-east-1b"
}

variable "ami_id" {
  default = "ami-077b05da33b42e8ba"
}

variable "instance_type" {
  default = "t2.micro"
}


variable "key_name" {
  description = "Existing EC2 key pair name"
  type        = string
}
