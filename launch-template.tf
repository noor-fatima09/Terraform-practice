resource "aws_launch_template" "wanderlust" {
  name_prefix = "wanderlust"

  image_id = var.ami
  instance_type = var.instance_type

  key_name = aws_key_pair.hehe.key_name

  vpc_security_group_ids = [aws_security_group.niko-sg.id]
  
  user_data = (file("install.sh"))

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size = 20
      volume_type = var.volume_type
    }
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "wanderlust"
    }
  }
}