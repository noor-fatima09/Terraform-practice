resource "aws_ebs_volume" "ebs-eg" {
  availability_zone = var.availability_zone
  size              = 10
  type              = "gp3"
  encrypted         = true     #it protects my data if someone gains access to the disk

tags = {
    Name = "ebs-eg"
  }
}