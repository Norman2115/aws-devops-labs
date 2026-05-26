resource "aws_lb_target_group" "ec2_target_group" {
  name     = "${var.project_name}-ec2-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = module.vpc.vpc_id

  health_check {
    enabled             = true
    interval            = 30
    protocol            = "HTTP"
    port                = "traffic-port"
    path                = "/"
    timeout             = 5
    healthy_threshold   = 3
    unhealthy_threshold = 3
  }

  tags = {
    Name = "${var.project_name}-ec2-tg"
  }
}