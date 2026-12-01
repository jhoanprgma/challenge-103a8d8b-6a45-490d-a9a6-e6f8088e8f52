# Variables para el módulo de cómputo
# Principios aplicados: DRY (centralización de variables), YAGNI (solo parámetros necesarios)

variable "project_name" {
  description = "Nombre del proyecto para taggear recursos"
  type        = string
}

variable "environment" {
  description = "Ambiente de despliegue (dev, staging, prod)"
  type        = string

  validation {
    condition     = trimspace(var.environment) != ""
    error_message = "El ambiente de despliegue no puede estar vacío."
  }
}

variable "vpc_id" {
  description = "ID de la VPC donde se crearán los recursos"
  type        = string
}

variable "private_subnet_ids" {
  description = "IDs de las subnets públicas para el grupo de autoescalado"
  type        = list(string)
}

variable "instance_type" {
  description = "Tipo de instancia EC2 para el servicio de banca"
  type        = string
}

variable "ami_id" {
  description = "ID de la AMI para las instancias EC2"
  type        = string
}

variable "min_size" {
  description = "Tamaño mínimo del grupo de autoescalado"
  type        = number
}

variable "max_size" {
  description = "Tamaño máximo del grupo de autoescalado"
  type        = number
}

variable "desired_capacity" {
  description = "Capacidad deseada del grupo de autoescalado"
  type        = number
}

variable "key_name" {
  description = "Nombre de la clave SSH para acceder a las instancias"
  type        = string
  default     = null
}

variable "security_group_egress_rules" {
  description = "Reglas dinámicas para el egress security group"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = [{
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }]
}

variable "security_group_ingress_rules" {
  description = "Reglas dinámicas para el ingress security group"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

variable "tags" {
  description = "Tags comunes para todos los recursos"
  type        = map(string)
  default     = {}
}
