resource "aws_autoscaling_group" "wanderlust_ag" {
  name = "wanderlust_ag"
  max_size = 4
  min_size = 1
  desired_capacity = 2
  health_check_grace_period = 300
  health_check_type = "ELB"
  vpc_zone_identifier = [aws_subnet.my-subnet.id]

   instance_maintenance_policy {
    min_healthy_percentage = 90
    max_healthy_percentage = 120
  }

    launch_template {
        id = aws_launch_template.wanderlust.id
        version = "$Latest"
    }

    target_group_arns = [aws_lb_target_group.lb-tg.arn]

}