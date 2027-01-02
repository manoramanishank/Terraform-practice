# Example-1 Keep as constant count and pass multiple names for EC2 instances
# EC2 Instance 
resource "aws_instance" "server" {
  ami                         = "ami-03bb220679d2049ac" 
  instance_type               = "t2.micro"
  count                      = 1
   tags = {
    Name = "Dev-${count.index}"
  } 
 }
 
 #Example-2 Keep as variable count and pass multiple names for EC2 instances
 variable "name" {
  type        = list(string)
  description = "List of names for EC2 instances"
  default     = ["Dev Instance", "UAT Instance","Stage Instance", "Prod Instance"]
}
# EC2 Instance 
resource "aws_instance" "Dynamicserver" {
  ami                         = "ami-03bb220679d2049ac" 
  instance_type               = "t2.micro"
  count                      = length(var.name)
   tags = {
    Name = var.name[count.index]
  } 
 }
