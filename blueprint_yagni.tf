# Pieza p3: Configuración con principio YAGNI
# Principio YAGNI (You Aren't Gonna Need It): No agregar funcionalidad antes de que sea necesaria
#
# Esta configuración demuestra:
# - Solo se definen los recursos estrictamente necesarios
# - No se incluyen configuraciones anticipadas o hipotéticas
# - Se evita el sobre-diseño

# Recursos mínimos necesarios para el servicio
resource "aws_vpc" "minimal" {
  cidr_block = "10.0.0.0/16"
  
  tags = {
    Name = "minimal-vpc"
    Environment = "yagni-demo"
    ManagedBy = "terraform"
  }
}

# Solo se define lo que se usa actualmente
output "yagni_vpc_id" {
  description = "ID de la VPC mínima creada con principio YAGNI"
  value       = aws_vpc.minimal.id
}

output "yagni_vpc_cidr" {
  description = "CIDR block de la VPC mínima"
  value       = aws_vpc.minimal.cidr_block
}

output "yagni_vpc_tags" {
  description = "Tags de la VPC mínima"
  value       = aws_vpc.minimal.tags
}