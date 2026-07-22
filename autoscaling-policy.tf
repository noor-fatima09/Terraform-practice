resource "aws_autoscaling_policy" "wanderlust_asg_policy" {
  name = "wanderlust_asg_policy"
   autoscaling_group_name = aws_autoscaling_group.wanderlust_ag.name
   scaling_adjustment = 2
   adjustment_type        = "ChangeInCapacity"
   cooldown = 300
}