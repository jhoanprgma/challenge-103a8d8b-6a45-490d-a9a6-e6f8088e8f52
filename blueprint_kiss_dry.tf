# Pieza p1: Configuración inicial de infraestructura
# Principios aplicados: KISS (Keep It Simple, Stupid) y DRY (Don't Repeat Yourself)
#
# Esta configuración demuestra:
# - KISS: Estructura simple y directa sin complejidad innecesaria
# - DRY: Uso de variables y módulos para evitar repetición

# Definición centralizada de configuración base
locals {
  base_config = {
    project     = "digital-banking"
    environment = "production"
    region      = "us-east-1"
  }
}

# Reutilización mediante módulo
module "network_kiss_dry" {
  source = "./modules/network"

  project_name = local.base_config.project
  environment  = local.base_config.environment
  vpc_cidr     = "10.0.0.0/16"
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
  tags        = {
    Project     = local.base_config.project
    Environment = local.base_config.environment
    ManagedBy   = "Terraform"
  }
}