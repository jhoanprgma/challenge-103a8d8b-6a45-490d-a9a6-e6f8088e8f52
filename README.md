# Implementación de principios de código limpio en infraestructura como código

El equipo de desarrollo necesita adoptar prácticas de código limpio en la implementación de infraestructura como código. El objetivo es aplicar los principios de diseño de software (KISS, SOLID, YAGNI, DRY) para mejorar la calidad y mantenibilidad del código. El dominio elegido es la configuración de infraestructura para un servicio de banca digital.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Practicas de codigo limpio |
| **Nivel** | senior-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 10 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** Terraform
- **Version:** 1.5

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y compila ejecutando `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate` en la raíz del repositorio.
- Confirma que el comando termina sin errores: el proyecto arranca y sus pruebas corren.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** El proyecto compila/arranca sin errores con `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate`.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración inicial siguiendo principios de código limpio

**Objetivo:** Aplicar los principios KISS y DRY en la configuración inicial de la infraestructura como código.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Identificar y eliminar redundancias en la configuración de la infraestructura.
- Simplificar la configuración para que sea fácil de entender y mantener.

**Entregable:** Configuración de infraestructura como código que aplica los principios KISS y DRY.

<details>
<summary>Pistas de conocimiento</summary>

- Identificar patrones repetitivos en la configuración.
- Usar variables y módulos para evitar redundancias.

</details>

### Fase 2: Aplicación de principios SOLID en la configuración

**Objetivo:** Aplicar los principios SOLID en la configuración de la infraestructura como código.

**Tiempo estimado:** 4 horas

**Instrucciones:**

- Identificar y aplicar los principios SOLID en la configuración de la infraestructura.
- Evaluar el impacto de la aplicación de SOLID en la mantenibilidad del código.

**Entregable:** Configuración de infraestructura como código que aplica los principios SOLID.

<details>
<summary>Pistas de conocimiento</summary>

- Comprender cada principio SOLID y su aplicación en la configuración.
- Evaluar la mantenibilidad del código después de aplicar SOLID.

</details>

### Fase 3: Aplicación de YAGNI en la configuración

**Objetivo:** Aplicar el principio YAGNI en la configuración de la infraestructura como código.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Identificar y eliminar funcionalidades no necesarias en la configuración de la infraestructura.
- Evaluar el impacto de la aplicación de YAGNI en la simplicidad del código.

**Entregable:** Configuración de infraestructura como código que aplica el principio YAGNI.

<details>
<summary>Pistas de conocimiento</summary>

- Identificar funcionalidades no necesarias en la configuración.
- Evaluar la simplicidad del código después de aplicar YAGNI.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué son los principios de código limpio y cómo se aplican en la configuración de infraestructura como código?
- **paraQueSirve**: ¿Para qué sirven los principios de código limpio en la configuración de infraestructura como código?
- **comoSeUsa**: ¿Cómo se aplican los principios de código limpio en la configuración de infraestructura como código?
- **erroresComunes**: ¿Cuáles son los errores comunes al aplicar los principios de código limpio en la configuración de infraestructura como código?
- **queDecisionesImplica**: ¿Qué decisiones implica la aplicación de los principios de código limpio en la configuración de infraestructura como código?

## Criterios de Evaluacion

- Aplicación del principio KISS en la configuración de infraestructura como código.
- Aplicación del principio DRY en la configuración de infraestructura como código.
- Aplicación de los principios SOLID en la configuración de infraestructura como código.
- Aplicación del principio YAGNI en la configuración de infraestructura como código.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración inicial siguiendo principios de código limpio | — | — | La configuración inicial usa módulos reutilizables para evitar duplicación de código (DRY); La configuración inicial es simple y directa, evitando complejidad innecesaria (KISS); Las variables y outputs están claramente definidos y documentados | — | — |
| f2 — Aplicación de principios SOLID en la configuración | Separación de responsabilidades y dependencias explícitas (SOLID) | — | Cada recurso tiene una única responsabilidad (SRP); Los módulos son abiertos a extensión pero cerrados a modificación (OCP); Las dependencias entre recursos son explícitas e inyectables (DIP); La configuración evita interfaces innecesariamente grandes (ISP) | — | — |
| f3 — Aplicación de YAGNI en la configuración | Evitar sobreingeniería (YAGNI) | — | La configuración solo incluye recursos y parámetros necesarios para el caso de uso actual; No hay recursos provisionados 'por si acaso' sin justificación clara; Los módulos y variables están diseñados para el alcance actual, sin sobreingeniería | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aplicación de YAGNI en la configuración | Centralización de configuración común (DRY) | — | La configuración solo incluye recursos y parámetros necesarios para el caso de uso actual; No hay recursos provisionados 'por si acaso' sin justificación clara; Los módulos y variables están diseñados para el alcance actual, sin sobreingeniería | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Restricciones del pedido

| Restriccion | Donde se cumple | Estado |
|-------------|-----------------|--------|
| Aplicar los principios KISS y DRY en la configuración inicial de la infraestructura como código | sin ubicar | Restriccion no verificada en sin ubicar |
| Aplicar los principios SOLID en la configuración de la infraestructura como código | sin ubicar | Verificada |
| Aplicar el principio YAGNI en la configuración de la infraestructura como código | sin ubicar | Restriccion no verificada en sin ubicar |

## Herramientas

- **SOLID**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **DRY**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **YAGNI**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **KISS**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Java**: Tecnologia del perfil del candidato: el reto se resuelve con ella.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
