resource "aws_key_pair" "hehe" {
  key_name = "hehe-1"
  public_key = file("hehe.pub")
}

resource "aws_instance" "wanderlust" {
  key_name = aws_key_pair.hehe.key_name  #old terraform use interpolation which was "${aws_key_pair.hehe.key_name}" now modern `terraform use `aws_key_pair.hehe.key_name` whch is called resource reference
  
  subnet_id = aws_subnet.my-subnet.id
  instance_type = var.instance_type
  ami = var.ami

  associate_public_ip_address = true  # Ensure public IP is assigned
  vpc_security_group_ids = [aws_security_group.niko-sg.id]  # Using the security group created in security-group.tf
    # Ensure the script is executable and in the correct path 
  # Ensure the script is executable and in the correct path
  # depends_on = [aws_internet_gateway.my-gateway]  # Ensure the internet gateway is created before the instance
  
  user_data = (file("install.sh"))

  root_block_device {
    volume_size = 20
    volume_type = var.volume_type
  }
  
  tags = {
    Name = "wanderlust"
  }
}

resource "aws_eip" "eip" {
  instance = aws_instance.wanderlust.id
  domain   = "vpc"
}