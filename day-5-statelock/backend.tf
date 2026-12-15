terraform {
  backend "s3" {
    bucket = "ec2terraformbuck"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
