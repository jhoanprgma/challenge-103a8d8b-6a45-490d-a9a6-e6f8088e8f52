# Valores locales para el módulo de cómputo
# Principios aplicados: DRY (centralización de configuración), KISS (definición simple y clara)

locals {
  # Tags comunes para todos los recursos del módulo de cómputo
  # Centraliza la configuración de etiquetas para evitar duplicación en múltiples recursos
  common_tags = {
    Module = "compute"
    Project     = var.project_name
    Environment = var.environment
  }

  # Tags adicionales que se fusionan con los tags personalizados
  merged_tags = merge(var.tags, local.common_tags)
}
