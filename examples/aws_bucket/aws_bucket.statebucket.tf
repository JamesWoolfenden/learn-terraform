resource "aws_s3_bucket" "statebucket" {
  #checkov:skip=CKV_AWS_18: "Ensure the S3 bucket has access logging enabled"
  #checkov:skip=CKV_AWS_144: Example code, no cross-region replication
  #checkov:skip=CKV2_AWS_61: Example code, no lifecycle configuration
  #checkov:skip=CKV2_AWS_62: Example code, no event notifications
  #checkov:skip=CKV_AWS_145: Example code, SSE-S3 is used rather than a KMS key

  bucket        = "${data.aws_caller_identity.current.account_id}-terraform-state"
  force_destroy = false

  tags = var.common_tags
}

resource "aws_s3_bucket_versioning" "statebucket" {
  bucket = aws_s3_bucket.statebucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "statebucket" {
  bucket = aws_s3_bucket.statebucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "statebucket" {
  bucket = aws_s3_bucket.statebucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
