resource "aws_s3_bucket" "cb-poc-athena-result" {
  bucket              = "cb-poc-athena-result"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "ap-southeast-1"
  tags                = {}
  tags_all            = {}

}

resource "aws_s3_bucket" "aws-glue-assets-140023401698-ap-southeast-1" {
  bucket              = "aws-glue-assets-140023401698-ap-southeast-1"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "ap-southeast-1"
  tags                = {}
  tags_all            = {}
}

resource "aws_s3_bucket" "production-poc-datalake-cb-bank" {
  bucket              = "production-poc-datalake-cb-bank"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "ap-southeast-1"
  tags = {
    "Environment" = "POC"
    "Name"        = "production-datalake-cb-bank"
  }
  tags_all = {
    "Environment" = "POC"
    "Name"        = "production-datalake-cb-bank"
  }

}

resource "aws_s3_bucket" "raw-poc-datalake-cb-bank" {
  bucket              = "raw-poc-datalake-cb-bank"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "ap-southeast-1"
  tags = {
    "Environment" = "POC"
    "Name"        = "raw-datalake-cb-bank"
  }
  tags_all = {
    "Environment" = "POC"
    "Name"        = "raw-datalake-cb-bank"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "athena" {
  bucket = aws_s3_bucket.cb-poc-athena-result.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
    bucket_key_enabled = false
  }

}

