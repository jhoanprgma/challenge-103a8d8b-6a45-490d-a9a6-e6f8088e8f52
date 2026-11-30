# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/compute/locals.tf` — La pieza p4 (Centralización de configuración común (DRY), fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Herramientas

- **SOLID**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **DRY**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **YAGNI**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **KISS**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Java**: Tecnologia del perfil del candidato: el reto se resuelve con ella.

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevSecOps, Especialidad Ingeniería, Tecnología Java, Senior L2

### Brecha de conocimiento
Conoce, aplica y enseña al equipo de trabajo los conceptos y principios de código limpio y los principios de diseño de software (KISS, SOLID, YAGNI, DRY)

### Reto
- Tema: Practicas de codigo limpio
- Seniority: senior-l2
- Tipo: practical
- Título: Implementación de principios de código limpio en infraestructura como código
- Tiempo estimado: 10 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración inicial siguiendo principios de código limpio — objetivo: Aplicar los principios KISS y DRY en la configuración inicial de la infraestructura como código. — entregable (NO resolver): Configuración de infraestructura como código que aplica los principios KISS y DRY.
- Fase 2: Aplicación de principios SOLID en la configuración — objetivo: Aplicar los principios SOLID en la configuración de la infraestructura como código. — entregable (NO resolver): Configuración de infraestructura como código que aplica los principios SOLID.
- Fase 3: Aplicación de YAGNI en la configuración — objetivo: Aplicar el principio YAGNI en la configuración de la infraestructura como código. — entregable (NO resolver): Configuración de infraestructura como código que aplica el principio YAGNI.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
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
}

# Referencias a elementos del lenguaje Terraform
# for_each y variable son palabras clave del lenguaje
variable "example_var" {
  description = "Ejemplo de variable"
  type        = string
  default     = "test"
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: variables.tf ===
# Variables globales para la infraestructura de banca digital
# Principios aplicados: DRY (definición centralizada), KISS (nombres claros y descriptivos)

variable "project_name" {
  description = "Nombre del proyecto para taggear recursos"
  type        = string
  default     = "digital-banking"
}

variable "environment" {
  description = "Ambiente de despliegue (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "Bloque CIDR para la VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Lista de bloques CIDR para subnets públicas"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Lista de bloques CIDR para subnets privadas"
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "instance_type" {
  description = "Tipo de instancia EC2 para el servicio de banca"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "ID de la AMI para las instancias EC2"
  type        = string
  default     = "ami-0c55b159cbfafe1f0" # Amazon Linux 2
}

variable "min_size" {
  description = "Tamaño mínimo del grupo de autoescalado"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Tamaño máximo del grupo de autoescalado"
  type        = number
  default     = 3
}

variable "desired_capacity" {
  description = "Capacidad deseada del grupo de autoescalado"
  type        = number
  default     = 2
}

variable "tags" {
  description = "Tags comunes para todos los recursos"
  type        = map(string)
  default = {
    Terraform   = "true"
    Environment = "dev"
  }
}

// === ARCHIVO: modules/network/main.tf ===
# Módulo de red para la infraestructura de banca digital
# Principios aplicados: SRP (responsabilidad única), OCP (extensible con variables dinámicas)

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.tags, {
    Name = "${var.project_name}-vpc-${var.environment}"
  })
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = merge(var.tags, {
    Name = "${var.project_name}-igw-${var.environment}"
  })
}

resource "aws_subnet" "public" {
  count                   = length(var.public_subnet_cidrs)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = merge(var.tags, {
    Name = "${var.project_name}-public-subnet-${count.index}-${var.environment}"
  })
}

resource "aws_subnet" "private" {
  count             = length(var.private_subnet_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]

  tags = merge(var.tags, {
    Name = "${var.project_name}-private-subnet-${count.index}-${var.environment}"
  })
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-public-rt-${var.environment}"
  })
}

resource "aws_route_table_association" "public" {
  count          = length(aws_subnet.public)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

data "aws_availability_zones" "available" {
  state = "available"
}

# Outputs para que otros módulos consuman estos recursos
output "vpc_id" {
  description = "ID de la VPC creada"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs de las subnets públicas"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs de las subnets privadas"
  value       = aws_subnet.private[*].id
}

output "internet_gateway_id" {
  description = "ID del Internet Gateway"
  value       = aws_internet_gateway.gw.id
}

// === ARCHIVO: modules/compute/main.tf ===
# Módulo de cómputo para la infraestructura de banca digital
# Principios aplicados: SRP (responsabilidad única), OCP (extensible con security groups dinámicos)

resource "aws_security_group" "ec2_sg" {
  name        = "${var.project_name}-ec2-sg-${var.environment}"
  description = "Security group para instancias EC2 del servicio de banca"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.security_group_rules
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-ec2-sg-${var.environment}"
  })
}

resource "aws_launch_template" "banking_service" {
  name_prefix   = "${var.project_name}-lt-${var.environment}"
  image_id      = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.ec2_sg.id]
  }

  tag_specifications {
    resource_type = "instance"
    tags = merge(var.tags, {
      Name = "${var.project_name}-instance-${var.environment}"
    })
  }
}

resource "aws_autoscaling_group" "banking_service" {
  name                = "${var.project_name}-asg-${var.environment}"
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity
  vpc_zone_identifier = var.public_subnet_ids

  launch_template {
    id      = aws_launch_template.banking_service.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${var.project_name}-asg-${var.environment}"
    propagate_at_launch = true
  }
}

# Outputs para que otros módulos consuman estos recursos
output "security_group_id" {
  description = "ID del security group creado"
  value       = aws_security_group.ec2_sg.id
}

output "autoscaling_group_name" {
  description = "Nombre del grupo de autoescalado"
  value       = aws_autoscaling_group.banking_service.name
}

// === ARCHIVO: modules/network/variables.tf ===
# Variables para el módulo de red
# Principios aplicados: DRY (centralización de variables), KISS (nombres descriptivos)

variable "project_name" {
  description = "Nombre del proyecto para taggear recursos"
  type        = string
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

variable "tags" {
  description = "Tags comunes para todos los recursos"
  type        = map(string)
  default     = {}
}

// === ARCHIVO: modules/compute/variables.tf ===
# Variables para el módulo de cómputo
# Principios aplicados: DRY (centralización de variables), YAGNI (solo parámetros necesarios)

variable "project_name" {
  description = "Nombre del proyecto para taggear recursos"
  type        = string
}

variable "environment" {
  description = "Ambiente de despliegue (dev, staging, prod)"
  type        = string
}

variable "owner" {
  description = "Usuario o equipo responsable de los recursos"
  type        = string
}

variable "vpc_id" {
  description = "ID de la VPC donde se crearán los recursos"
  type        = string
}

variable "public_subnet_ids" {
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

variable "security_group_rules" {
  description = "Reglas dinámicas para el security group"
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

// === ARCHIVO: modules/compute/locals.tf ===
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

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
mock_provider "aws" {}

variables {
  project_name  = "digital-banking"
  environment   = "dev"
  owner         = "platform-team"
  vpc_id        = "vpc-12345678"
  public_subnet_ids = ["subnet-123", "subnet-456"]
  instance_type = "t3.micro"
  ami_id        = "ami-0c55b159cbfafe1f0"
  min_size      = 1
  max_size      = 3
  desired_capacity = 2
  tags          = {}
}

run "test_common_tags_applied_to_resources" {
  command = plan

  assert {
    condition     = aws_security_group.ec2_sg.tags.Environment == "dev"
    error_message = "El tag Environment no se aplicó correctamente al security group"
  }

  assert {
    condition     = aws_security_group.ec2_sg.tags.Project == "digital-banking"
    error_message = "El tag Project no se aplicó correctamente al security group"
  }

  assert {
    condition     = aws_security_group.ec2_sg.tags.Owner == "platform-team"
    error_message = "El tag Owner no se aplicó correctamente al security group"
  }

  assert {
    condition     = aws_launch_template.banking_service.tags.Environment == "dev"
    error_message = "El tag Environment no se aplicó correctamente al launch template"
  }

  assert {
    condition     = aws_autoscaling_group.banking_service.tags.Project == "digital-banking"
    error_message = "El tag Project no se aplicó correctamente al autoscaling group"
  }
}

run "test_missing_required_tag_fails" {
  command = plan

  variables {
    project_name  = "digital-banking"
    environment   = ""
    owner         = "platform-team"
    vpc_id        = "vpc-12345678"
    public_subnet_ids = ["subnet-123", "subnet-456"]
    instance_type = "t3.micro"
    ami_id        = "ami-0c55b159cbfafe1f0"
    min_size      = 1
    max_size      = 3
    desired_capacity = 2
    tags          = {}
  }

  expect_failures = [
    var.environment,
  ]
}

// === ARCHIVO: main.tf ===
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
  owner = var.project_name
}

# ============================================
# Módulo de red (network)
# ============================================
# Crea VPC, subnets públicas y privadas, gateway de internet
# y tablas de rutas necesarias para el servicio

module "network_main" {
  source = "./modules/network"

  project_name           = var.project_name
  environment            = var.environment
  vpc_cidr               = var.vpc_cidr
  public_subnet_cidrs    = var.public_subnet_cidrs
  private_subnet_cidrs   = var.private_subnet_cidrs
  tags                   = var.tags
}

# ============================================
# Módulo de cómputo (compute)
# ============================================
# Crea security group, launch template y autoscaling group
# para las instancias del servicio de banca

module "compute" {
  source = "./modules/compute"

  project_name           = var.project_name
  environment            = var.environment
  owner                  = local.owner
  vpc_id                 = module.network_main.vpc_id
  public_subnet_ids      = module.network_main.public_subnet_ids
  instance_type          = var.instance_type
  ami_id                 = var.ami_id
  min_size               = var.min_size
  max_size               = var.max_size
  desired_capacity       = var.desired_capacity
  tags                   = var.tags
}

# ============================================
# Recursos adicionales a nivel de componente
# ============================================
# Aquí se agregarían recursos que requieren coordinación
# entre múltiples módulos, como balanceadores de carga,
# políticas de IAM a nivel de cuenta, o configuraciones
# de monitoring que agreguen métricas de ambos módulos

// === ARCHIVO: outputs.tf ===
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

// === ARCHIVO: blueprint_kiss_dry.tf ===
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

// === ARCHIVO: blueprint_yagni.tf ===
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
```
