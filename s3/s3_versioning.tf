resource "aws_s3_bucket_versioning" "mini_bucket_versioning" {
  bucket = aws_s3_bucket.mini_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}