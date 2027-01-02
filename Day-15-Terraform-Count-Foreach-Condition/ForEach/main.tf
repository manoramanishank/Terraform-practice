#Example-Using ForEach pass multiple names for EC2 instances
 variable "name" {
  type        = list(string)
  description = "List of names for EC2 instances"
  default     = ["Dev Instance", "UAT Instance","Stage Instance", "Prod Instance"]
}
# EC2 Instance 
resource "aws_instance" "Dynamicserver" {
  ami                         = "ami-03bb220679d2049ac" 
  instance_type               = "t2.micro"
  for_each = toset(var.name)
   tags = {
    Name = each.key
  } 
 }
 