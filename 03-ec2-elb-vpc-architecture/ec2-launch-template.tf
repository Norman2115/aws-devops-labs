data "aws_ami" "latest_amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-6.1-x86_64"]
  }
}

resource "aws_launch_template" "ec2_template" {
  name = "${var.project_name}-ec2-template"

  image_id = data.aws_ami.latest_amazon_linux.id

  instance_type = "t3.micro"

  block_device_mappings {
    device_name = "/dev/sdf"

    ebs {
      volume_size = 4
      volume_type = "gp3"
    }
  }

  ebs_optimized = true

  instance_initiated_shutdown_behavior = "terminate"

  monitoring {
    enabled = true
  }

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  iam_instance_profile {
    name = aws_iam_instance_profile.instance_profile.name
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${var.project_name}-ec2-instance"
    }
  }

  tag_specifications {
    resource_type = "volume"

    tags = {
      Name = "${var.project_name}-ec2-volume"
    }
  }

  user_data = base64encode(file("${path.module}/user-data/example.sh"))
}
