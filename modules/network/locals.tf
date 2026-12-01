# Valores locales para el módulo de red
# Principios aplicados: DRY (centralización de configuración), KISS (definición simple y clara)

locals {
  # Tags comunes para todos los recursos del módulo de red
  common_tags = {
    Module = "network"
    Project     = var.project_name
    Environment = var.environment
  }

  # Tags adicionales que se fusionan con los tags personalizados
  merged_tags = merge(var.tags, local.common_tags)

  # Zonas de disponibilidad: usa la variable si se provee, si no consulta las disponibles en la región
  availability_zones = length(var.availability_zones) > 0 ? var.availability_zones : data.aws_availability_zones.available.names
}
