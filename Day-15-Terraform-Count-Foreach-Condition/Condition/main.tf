#Example-1 Using Conditions pass multiple names for EC2 instances for region and create EC2 instances based on region
variable "aws_region" {
  description = "The region in which to create the infrastructure"
  type        = string
  nullable    = false
  default     = "us-east-1" #here we need to define either us-west-1 or eu-west-2 if i give other region will get error 
  validation {
    condition = var.aws_region == "us-east-1" || var.aws_region == "ap-south-1"
    error_message = "The variable 'aws_region' must be one of the following regions: us-east-1, ap-south-1"
  }
}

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


# Example-2
variable "create_bucket" {
  type    = bool #true or false
  default =  true
}

resource "aws_s3_bucket" "example" {
  count  = var.create_bucket ? 1 : 0
  bucket = "my-terraformeeee-examplebbbbb"
}

## Example-3  If var.environment == "prod" , create 3 instances, else create 1 instance
variable "environment" {
  type    = string
  default = "prod"
}

resource "aws_instance" "example" {
  count         = var.environment == "prod" ? 3 : 1
  ami           = "ami-03bb220679d2049ac"
  instance_type = "t2.micro"

  tags = {
    Name = "example-${count.index}"
  }
}
