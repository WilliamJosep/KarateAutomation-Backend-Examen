# Estrategia de Automatización

## Objetivo

Automatizar las pruebas funcionales del módulo **Usuarios** de la API ServeRest utilizando **Karate DSL**, validando las operaciones CRUD y el manejo de escenarios positivos y negativos.

## Alcance

Se automatizaron los siguientes servicios:

- GET /usuarios
- POST /usuarios
- GET /usuarios/{id}
- PUT /usuarios/{id}
- DELETE /usuarios/{id}

## Tecnologías

- Java 11
- Maven
- Karate DSL
- JUnit 5
- Git

## Diseño de la solución

El proyecto se organizó con una estructura modular basada en **Features**, un **Runner** para la ejecución de pruebas, configuración centralizada en `karate-config.js` y generación dinámica de datos mediante `DataGenerator`.

## Validaciones

Se verificó:

- Código HTTP.
- Contenido de la respuesta.
- Estructura mediante JSON Schema.
- Mensajes devueltos por la API.
- Datos dinámicos para evitar duplicidad.

## Reportes

La ejecución genera automáticamente un reporte HTML en:

```text
target/karate-reports/karate-summary.html
```

## Buenas prácticas

- Organización por funcionalidades.
- Datos reutilizables y dinámicos.
- Validaciones con JSON Schema.
- Escenarios independientes y mantenibles.

## Mejoras futuras

- Integración con GitHub Actions o Jenkins.
- Ejecución por ambientes.
- Ejecución en paralelo.
- Reportes con Allure.

## Conclusión

La solución implementada permite ejecutar pruebas API de forma confiable, mantenible y repetible, proporcionando una base sólida para futuros procesos de integración continua.