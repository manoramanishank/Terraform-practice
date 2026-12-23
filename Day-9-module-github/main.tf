module "gittest" {
  source = "github.com/manoramanishank/Terraform-practice/Day-9-modules" #ec2 and s3 bucket module
  region = "us-east-1"
  ami = "ami-03bb220679d2049ac"
  instance_type = "t2.micro"
}