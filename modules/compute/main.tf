# Módulo de cómputo para la infraestructura de banca digital
# Principios aplicados: SRP (responsabilidad única), OCP (extensible con security groups dinámicos)

resource "aws_security_group" "ec2_sg" {
  name        = "${var.project_name}-ec2-sg-${var.environment}"
  description = "Security group para instancias EC2 del servicio de banca"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.security_group_ingress_rules
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  dynamic "egress" {
    for_each = var.security_group_egress_rules
    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
    }
  }

  tags = merge(local.merged_tags, {
    Name = "${var.project_name}-ec2-sg-${var.environment}"
  })
}

resource "aws_launch_template" "banking_service" {
  name_prefix   = "${var.project_name}-lt-${var.environment}"
  image_id      = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.ec2_sg.id]
  }

  # Tags applied to the launch template resource itself
  tags = merge(local.merged_tags, {
    Name = "${var.project_name}-lt-${var.environment}"
  })

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.merged_tags, {
      Name = "${var.project_name}-instance-${var.environment}"
    })
  }
}

resource "aws_autoscaling_group" "banking_service" {
  name                = "${var.project_name}-asg-${var.environment}"
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity
  vpc_zone_identifier = var.private_subnet_ids

  launch_template {
    id      = aws_launch_template.banking_service.id
    version = "$Latest"
  }

  dynamic "tag" {
    for_each = merge(local.merged_tags, {
      Name = "${var.project_name}-asg-${var.environment}"
    })

    content {
      key                 = tag.key
      value               = tag.value
      propagate_at_launch = true
    }
  }
}
