# 👥 3. Operación de Clubes de Lectura

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle

actor "Moderador" as Mod

rectangle "Módulo Administrativo Web" {
    usecase "Programar sesiones de\nlectura" as CU10
    usecase "Generar código QR\ndinámico de asistencia" as CU11
    usecase "Generar código de\nasistencia manual" as CU12
    usecase "Gestionar votaciones de\nlibros" as CU13
}

Mod --> CU10
Mod --> CU11
Mod --> CU12
Mod --> CU13
@enduml
```

### CU-10: Programar Sesiones de Lectura

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Moderador |
| **Propósito** | Planificar reuniones en calendario definiendo horario y modalidad. |
| **Precondiciones** | Autenticado como Moderador y asignado a un club activo. |
| **Postcondiciones**| Registro en la tabla `sesiones` con horarios estandarizados en UTC. |
| **Flujos Alternativos**| - Edición/cancelación.<br>- Validación de traslape de horarios. |

### CU-11: Generar Código QR Dinámico

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Moderador |
| **Propósito** | Proyectar QR temporal (TTL 30s) para asistencia presencial. |
| **Precondiciones** | Sesión programada en ventana de tiempo válida y conexión a internet. |
| **Postcondiciones**| Generación de token temporal asociado a la sesión. |
| **Flujos Alternativos**| - Validación de intento de proyección fuera de horario. |

### CU-12: Generar Código de Asistencia Manual (OTP)

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Moderador |
| **Propósito** | Generar código alfanumérico temporal como contingencia o para modalidad virtual. |
| **Precondiciones** | Sesión activa. |
| **Postcondiciones**| Almacenamiento en caché de código de 6 caracteres vinculado a la sesión. |
| **Flujos Alternativos**| - Regeneración automática por colisión de códigos en caché. |

### CU-13: Gestionar Votaciones de Libros

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Moderador |
| **Propósito** | Configurar y monitorear encuestas para selección de lectura. |
| **Precondiciones** | Sugerencias aprobadas existentes en la unidad. |
| **Postcondiciones**| Inserción en tabla `votaciones` vinculando opciones desde `sugerencias_lecturas`. |
| **Flujos Alternativos**| - Cierre anticipado manual. |
