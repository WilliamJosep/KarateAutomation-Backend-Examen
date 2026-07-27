# Backend Automation - ServeRest

## Descripción

Proyecto de automatización de pruebas API desarrollado como parte de una prueba técnica utilizando Karate DSL.

La automatización cubre el CRUD completo del módulo **Usuarios** de la API ServeRest, incluyendo casos positivos y negativos, validación de respuestas y generación de reportes HTML.

---

## Tecnologías utilizadas

- Java 11
- Maven 3.9.x
- Karate DSL 1.4.1
- JUnit 5
- Git
- GitHub

---

## Estructura del proyecto

```
Backend-Karate
│
├── README.md
├── pom.xml
│
├── src
│   └── test
│       ├── java
│       │   ├── helpers
│       │   │   └── DataGenerator.java
│       │   └── runners
│       │       └── RunnerTest.java
│       │
│       └── resources
│           ├── features
│           │   └── usuarios
│           │
│           ├── schemas
│           └── karate-config.js
```

---

## Casos automatizados

### Casos positivos

- Obtener listado de usuarios
- Registrar usuario
- Obtener usuario por ID
- Actualizar usuario
- Eliminar usuario

### Casos negativos

- Registrar usuario con email duplicado
- Buscar usuario inexistente
- Eliminar usuario inexistente

---

## Validaciones realizadas

- Código HTTP
- Body de la respuesta
- Validación mediante JSON Schema
- Datos dinámicos utilizando UUID
- Validación de mensajes de respuesta

---

## Reportes

Karate genera automáticamente reportes HTML.

Ruta del reporte:

```
target/karate-reports/karate-summary.html
```

---

## Requisitos

- Java 11
- Maven 3.9 o superior
- Git

---

## Ejecución

Ejecutar todas las pruebas:

```bash
mvn clean test
```

---

## Resultado esperado

```
Tests run: 8
Failures: 0
Errors: 0

BUILD SUCCESS
```

---

## Autor

William Quiroz