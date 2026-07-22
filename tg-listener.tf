resource "aws_lb_listener" "name" {
  load_balancer_arn = aws_lb.my-lb.arn
  port = 80
    protocol = "HTTP"
    default_action {
      type = "forward"
      target_group_arn = aws_lb_target_group.lb-tg.arn
    }
}