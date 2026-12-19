terraform {
  backend "s3" {
    bucket = "statelockaws"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
