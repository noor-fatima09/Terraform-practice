resource "aws_volume_attachment" "ebs-attachment" {
  device_name = "/dev/nv1n1"
  volume_id   = aws_ebs_volume.ebs-eg.id
  instance_id = aws_instance.wanderlust.id

}