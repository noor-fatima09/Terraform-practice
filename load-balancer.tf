resource "aws_lb" "my-lb" {
   name = "my-load-balancer"
   internal = false
    load_balancer_type = "application"
    security_groups = [aws_security_group.niko-sg.id]
    subnets = [aws_subnet.my-subnet.id]
}