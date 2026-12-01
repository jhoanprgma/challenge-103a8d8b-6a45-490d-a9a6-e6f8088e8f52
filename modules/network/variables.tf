# Variables para el módulo de red
# Principios aplicados: DRY (centralización de variables), KISS (nombres descriptivos)

variable "project_name" {
  description = "Nombre del proyecto para taggear recursos"
  type        = string
  default     = "digital-banking"
}

variable "environment" {
  description = "Ambiente de despliegue (dev, staging, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "Bloque CIDR para la VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Lista de bloques CIDR para subnets públicas"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Lista de bloques CIDR para subnets privadas"
  type        = list(string)
}

variable "availability_zones" {
  description = "Lista de zonas de disponibilidad a usar. Si está vacía, se consultan las zonas disponibles en la región."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags comunes para todos los recursos"
  type        = map(string)
  default     = {}
}
