# Outputs para que otros módulos consuman estos recursos
output "security_group_id" {
  description = "ID del security group creado"
  value       = aws_security_group.ec2_sg.id
}

output "autoscaling_group_name" {
  description = "Nombre del grupo de autoescalado"
  value       = aws_autoscaling_group.banking_service.name
}
