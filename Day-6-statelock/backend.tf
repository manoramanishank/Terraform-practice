terraform {
  backend "s3" {
    bucket = "statelockaws"
    key    = "terraform.tfstate"
    encrypt        = true
    use_lockfile     = true #s3 native locking supported  tf version 1.0.0 and above
    region = "us-east-1"
  }
}
