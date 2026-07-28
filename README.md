# QA Automation Backend - Karate DSL

## Descripción

Proyecto de automatización de pruebas API desarrollado con **Java**, **Karate DSL** y **Maven**.

Se automatizó el CRUD del módulo **Usuarios** de la API ServeRest, incluyendo escenarios positivos y negativos con validaciones de respuesta.

## Tecnologías

- Java 11
- Maven
- Karate DSL
- JUnit 5
- Git

## Casos automatizados

### Positivos

- ✅ Obtener listado de usuarios
- ✅ Registrar usuario
- ✅ Obtener usuario por ID
- ✅ Actualizar usuario
- ✅ Eliminar usuario

### Negativos

- ✅ Registrar usuario con email duplicado
- ✅ Buscar usuario inexistente
- ✅ Eliminar usuario inexistente

## Validaciones

- Código HTTP
- Body de la respuesta
- JSON Schema
- Datos dinámicos (UUID)
- Mensajes de respuesta

## Ejecutar el proyecto

```bash
mvn clean test
```

## Resultado esperado

```text
Tests run: 8
Failures: 0
Errors: 0

BUILD SUCCESS
```

## Reporte

Después de la ejecución se genera el reporte HTML:

```text
target/karate-reports/karate-summary.html
```

## Autor

William Joseph Quiroz Salazar