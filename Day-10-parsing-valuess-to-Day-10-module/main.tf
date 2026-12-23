module "dev" {
  source = "../Day-10-modules " # our own module

  bucket_name = "my-s3-bucket-munii-test-ndi"
  versioning_enabled = true
#   bucket_acl = "private"
}