resource "aws_s3_bucket" "my_bucket" {
    bucket = "2026-dec-bucket-creation"
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.my_bucket.id

  versioning_configuration {
   status = "enabled" 
  }
}

terraform {
  backend "s3" {
    bucket = "2026-dec-bucket-creation"
    key = "dev/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
    use_lockfile = true
  }
}