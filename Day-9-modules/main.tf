resource "aws_instance" "name" {
  instance_type = var.instance_type
  ami           = var.ami
}
resource "aws_vpc" "name" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "my-vpc"
  }
}
resource "aws_s3_bucket" "name" {
  bucket = "my-s3-bucket-terra-uuuuu-uuuform-practice"
  tags = {
    Name        = "My S3 Bucket"
    Environment = "Dev"
  }
}