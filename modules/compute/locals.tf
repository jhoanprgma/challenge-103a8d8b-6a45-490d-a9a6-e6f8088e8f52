# Valores locales para el módulo de cómputo
# Principios aplicados: DRY (centralización de configuración), KISS (definición simple y clara)

locals {
  # Tags comunes para todos los recursos del módulo de cómputo
  # Centraliza la configuración de etiquetas para evitar duplicación en múltiples recursos
  common_tags = {
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Module      = "compute"
  }

  # Tags adicionales que se fusionan con los tags personalizados
  merged_tags = merge(local.common_tags, var.tags)
}