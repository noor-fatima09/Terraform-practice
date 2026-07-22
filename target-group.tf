resource "aws_lb_target_group" "lb-tg" {
  name = "my-target-group"
  port = 80
  protocol = "HTTP"
  vpc_id = aws_vpc.my-vpc.id
}