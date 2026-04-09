# 🚀 API Automation Suite - Restful-Booker

Este repositorio contiene una suite de pruebas automatizadas para la API **Restful-Booker**, desarrollada como parte de un ejercicio técnico. Se ha utilizado **Karate DSL** debido a su potencia para pruebas BDD y validación de servicios REST.

## 🛠️ Tecnologías Utilizadas
* **Lenguaje:** Java 17
* **Framework de Pruebas:** Karate DSL (v1.5.0)
* **Gestor de Dependencias:** Maven
* **Reportes:** Karate Reports (HTML)
* **IDE:** IntelliJ IDEA

## 📂 Estructura del Proyecto
La estructura sigue las mejores prácticas de Karate para mantener la modularidad:

```text
src/test/java
├── features/
│   ├── auth/           # Escenarios de autenticación (CreateToken)
│   └── booking/        # Escenarios de negocio (GetBooking, UpdateBooking)
├── karate-config.js    # Configuración global del entorno
└── TestRunner.java     # Ejecutor de pruebas JUnit 5
```

# 🧪 Endpoints Automatizados
Se han cubierto los siguientes endpoints según el requerimiento:

Auth - CreateToken: * Escenario Happy Path (Credenciales válidas).

Escenario Unhappy Path (Credenciales incorrectas).

Booking - GetBooking:

Validación de obtención de IDs de reserva.

Booking - UpdateBooking:

Estrategia de Pre-requisito: Se crea una reserva nueva antes de actualizarla para asegurar que el ID sea válido.

Validación de campos actualizados.

Validación de error (403 Forbidden) al no enviar token.

# 🚀 Cómo ejecutar las pruebas
Requisitos previos:
JDK 17

Maven instalado

Comandos:
Para ejecutar todos los tests y generar el reporte:
```
Bash
mvn clean test
```
