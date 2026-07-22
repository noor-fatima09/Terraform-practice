resource "aws_cloudwatch_metric_alarm" "my_alarm" {
  alarm_name = "my_alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
   metric_name = "CPUUtilization"
   evaluation_periods = "2"
   namespace = "AWS/EC2"
   period = 120
   statistic = "Average"
    threshold = 80

    dimensions = {
        AutoScalingGroupName = aws_autoscaling_group.wanderlust_ag.name
    }

    alarm_actions     = [aws_autoscaling_policy.wanderlust_asg_policy.arn]
    alarm_description = "This metric monitors ec2 cpu utilization"
}