# Configuración raíz del componente de infraestructura
# Coordina la invocación de módulos para crear la infraestructura completa
# del servicio de banca digital

terraform {
  # Backend configuration would go here in production
  # For this exercise, we use local state
}

# ============================================
# Variables locales para valores derivados
# ============================================
# El owner se deriva del project_name para mantener consistencia
# y evitar duplicación de valores en la configuración

locals {
  common_tags = {
    Owner       = var.project_owner
    Project     = var.project_name
    ManagedBy   = "Terraform"
    Environment = var.environment
  }

  tags = merge(local.common_tags, var.tags)
}

# ============================================
# Módulo de red (network)
# ============================================
# Crea VPC, subnets públicas y privadas, gateway de internet
# y tablas de rutas necesarias para el servicio

module "network_main" {
  source = "./modules/network"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  tags                 = local.tags
}

# ============================================
# Módulo de cómputo (compute)
# ============================================
# Crea security group, launch template y autoscaling group
# para las instancias del servicio de banca

module "compute" {
  source = "./modules/compute"

  project_name      = var.project_name
  environment       = var.environment
  vpc_id            = module.network_main.vpc_id
  public_subnet_ids = module.network_main.public_subnet_ids
  instance_type     = var.instance_type
  ami_id            = var.ami_id
  min_size          = var.min_size
  max_size          = var.max_size
  desired_capacity  = var.desired_capacity
  tags              = local.tags
}

# ============================================
# Recursos adicionales a nivel de componente
# ============================================
# Aquí se agregarían recursos que requieren coordinación
# entre múltiples módulos, como balanceadores de carga,
# políticas de IAM a nivel de cuenta, o configuraciones
# de monitoring que agreguen métricas de ambos módulos
