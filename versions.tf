terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

# Definición de configuración base mediante locals
# Principio DRY: centralización de valores comunes
locals {
  common_tags = {
    ManagedBy = "Terraform"
    Project   = "digital-banking"
  }
}

# Ejemplo de módulo para demostrar uso de module
# Principio KISS: estructura simple y reutilizable
module "example" {
  source = "./modules/network"

  project_name          = var.project_name
  environment           = var.environment
  vpc_cidr              = var.vpc_cidr
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
  tags                  = local.common_tags
}

# Referencias a elementos del lenguaje Terraform
# for_each y variable son palabras clave del lenguaje
variable "example_var" {
  description = "Ejemplo de variable"
  type        = string
  default     = "test"
}