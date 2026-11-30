# Módulo de cómputo para la infraestructura de banca digital
# Principios aplicados: SRP (responsabilidad única), OCP (extensible con security groups dinámicos)

resource "aws_security_group" "ec2_sg" {
  name        = "${var.project_name}-ec2-sg-${var.environment}"
  description = "Security group para instancias EC2 del servicio de banca"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.security_group_rules
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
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

  tag_specifications {
    resource_type = "instance"
    tags = merge(var.tags, {
      Name = "${var.project_name}-instance-${var.environment}"
    })
  }
}

resource "aws_autoscaling_group" "banking_service" {
  name                = "${var.project_name}-asg-${var.environment}"
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity
  vpc_zone_identifier = var.public_subnet_ids

  launch_template {
    id      = aws_launch_template.banking_service.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${var.project_name}-asg-${var.environment}"
    propagate_at_launch = true
  }
}

# Outputs para que otros módulos consuman estos recursos
output "security_group_id" {
  description = "ID del security group creado"
  value       = aws_security_group.ec2_sg.id
}

output "autoscaling_group_name" {
  description = "Nombre del grupo de autoescalado"
  value       = aws_autoscaling_group.banking_service.name
}