resource "aws_s3_object" "mini_s3_object" {
  bucket = aws_s3_bucket.mini_bucket.id
  key    = "backup/my-backup.txt"
  source = "s3_object.txt"
  
}