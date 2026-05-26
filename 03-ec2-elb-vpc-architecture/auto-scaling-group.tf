resource "aws_autoscaling_group" "ec2-asg" {
  vpc_zone_identifier = module.vpc.private_subnets

  desired_capacity = 2
  min_size         = 2
  max_size         = 4

  health_check_grace_period = 300
  health_check_type         = "ELB"

  launch_template {
    id      = aws_launch_template.ec2_template.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.ec2_target_group.arn]
}