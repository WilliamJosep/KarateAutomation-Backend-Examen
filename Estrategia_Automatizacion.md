# Estrategia de Automatización

## 1. Objetivo

Automatizar las pruebas funcionales de la API ServeRest para el módulo de Usuarios, validando el correcto funcionamiento de las operaciones CRUD mediante Karate DSL.

---

## 2. Alcance

Se automatizaron los siguientes servicios:

- GET /usuarios
- POST /usuarios
- GET /usuarios/{id}
- PUT /usuarios/{id}
- DELETE /usuarios/{id}

También se incluyeron escenarios negativos para validar el manejo de errores de la API.

---

## 3. Herramientas utilizadas

- Java 11
- Maven
- Karate DSL
- JUnit 5
- Git
- GitHub

---

## 4. Diseño de la solución

El proyecto fue organizado siguiendo una estructura modular:

- Features por funcionalidad.
- Runner independiente.
- Generación dinámica de datos mediante Java.
- Configuración centralizada en karate-config.js.
- Validación mediante JSON Schema.

Esta estructura facilita el mantenimiento y la escalabilidad del proyecto.

---

## 5. Estrategia de pruebas

Se automatizaron escenarios positivos y negativos.

### Escenarios positivos

- Obtener usuarios.
- Registrar usuario.
- Obtener usuario por ID.
- Actualizar usuario.
- Eliminar usuario.

### Escenarios negativos

- Registrar un correo duplicado.
- Buscar usuario inexistente.
- Eliminar usuario inexistente.

---

## 6. Validaciones realizadas

Durante la ejecución de las pruebas se validó:

- Código HTTP.
- Estructura del JSON.
- Contenido de la respuesta.
- Identificador (_id).
- Datos registrados.
- Mensajes devueltos por la API.

---

## 7. Generación de datos

Para evitar conflictos entre ejecuciones se implementó una clase `DataGenerator`, que genera nombres y correos electrónicos únicos utilizando UUID.

Esto permite que las pruebas sean independientes y repetibles.

---

## 8. Reportes

Karate genera automáticamente reportes HTML después de cada ejecución.

Ruta:

target/karate-reports/karate-summary.html

---

## 9. Buenas prácticas aplicadas

- Datos dinámicos.
- Validaciones mediante JSON Schema.
- Separación de responsabilidades.
- Features organizados por funcionalidad.
- Código reutilizable.
- Proyecto preparado para integración continua.

---

## 10. Posibles mejoras

Como evolución del proyecto se podrían incorporar:

- Integración con Jenkins o GitHub Actions.
- Ejecución por ambientes (QA, DEV, PROD).
- Ejecución en paralelo.
- Generación de reportes con Allure.
- Integración con herramientas de gestión de pruebas como Xray o Zephyr.

---

## Conclusión

La solución implementada proporciona una base sólida para la automatización de pruebas API, permitiendo validar de forma rápida, repetible y mantenible el módulo de Usuarios de ServeRest mediante Karate DSL.