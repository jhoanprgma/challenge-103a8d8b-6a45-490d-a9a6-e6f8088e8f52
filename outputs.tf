# Outputs globales del componente
# Expone la información necesaria para que otros componentes
# o sistemas externos se integren con esta infraestructura

# IDs de las subnets públicas para balanceadores de carga
output "public_subnet_ids" {
  description = "IDs de las subnets públicas donde se pueden desplegar ALBs"
  value       = module.network_main.public_subnet_ids
}

# IDs de las subnets privadas para las instancias del servicio
output "private_subnet_ids" {
  description = "IDs de las subnets privadas donde operan las instancias"
  value       = module.network_main.private_subnet_ids
}

# ID del gateway de internet para conectividad externa
output "internet_gateway_id" {
  description = "ID del Internet Gateway para acceso a internet"
  value       = module.network_main.internet_gateway_id
}

# Nombre del grupo de autoescalado para métricas y escalado
output "autoscaling_group_name" {
  description = "Nombre del grupo de autoescalado del servicio"
  value       = module.compute.autoscaling_group_name
}

# ID del security group aplicado a las instancias
output "security_group_id" {
  description = "ID del security group para las instancias del servicio"
  value       = module.compute.security_group_id
}
