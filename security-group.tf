resource "aws_security_group" "niko-sg" {
   name       = "niko-sg"
   vpc_id     = aws_vpc.my-vpc.id
   description = "Allow inbound traffic on port 80 and 22 and 443"

   ingress {
     from_port   = 80
     to_port     = 80
     protocol    = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
}
   
   ingress {
     from_port   = 22
     to_port     = 22
     protocol    = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
}
   
   ingress {
     from_port   = 443
     to_port     = 443
     protocol    = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
}

    egress {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
}

tags = {
    Name = "niko-sg"
  }
}