resource "aws_s3_bucket" "mini_bucket" {
  bucket = "mini_bucket"

  tags = {
    name = "mini_bucket"
  }
}