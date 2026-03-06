# 📱 4. Aplicación Móvil (Lector)

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle

actor "Lector" as Lector

rectangle "Aplicación móvil" {
    usecase "Registrar cuentas de\nusuario" as CU14
    usecase "Inscribirse en clubes de\nlectura" as CU15
    usecase "Registrar asistencia" as CU16
    usecase "Proponer lecturas" as CU17
    usecase "Votar por próximas\nlecturas" as CU18
    usecase "Consultar perfil y\nprogresión (gamificación)" as CU19
    usecase "Registrar avance de\nlectura" as CU20
}

Lector --> CU14
Lector --> CU15
Lector --> CU16
Lector --> CU17
Lector --> CU18
Lector --> CU19
Lector --> CU20
@enduml
```

### CU-14: Registrar Cuenta de Usuario

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Lector |
| **Propósito** | Creación de cuenta desde la App móvil. |
| **Precondiciones** | Dispositivo con internet y datos no registrados previamente. |
| **Postcondiciones**| Registro en `usuarios` y generación de Token de acceso API (Sanctum) almacenado de forma segura. |
| **Flujos Alternativos**| - Registro de usuario externo sin carnet.<br>- Verificación por correo OTP. |

### CU-15: Inscribirse en Clubes de Lectura

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Lector |
| **Propósito** | Unirse a clubes del catálogo centralizado. |
| **Precondiciones** | Usuario autenticado (Token válido) y clubes activos existentes. |
| **Postcondiciones**| Inserción en la tabla `club_usuario` vinculando al lector con el club seleccionado. |
| **Flujos Alternativos**| - Restricción por aforo máximo.<br>- Exclusividad para estudiantes matriculados. |

### CU-16: Registrar Asistencia

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Lector |
| **Propósito** | Escanear QR o ingresar OTP para validar presencia. |
| **Precondiciones** | Inscrito en el club, sesión activa y permisos de cámara concedidos. |
| **Postcondiciones**| Registro en tabla `asistencias` y actualización de `bitacora_xp`. |
| **Flujos Alternativos**| - Fallo por código expirado (TTL > 30s).<br>- Uso de OTP.<br>- Denegación de cámara.<br>- Conflicto HTTP 409 por asistencia duplicada. |

### CU-17: Proponer Lecturas

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Lector |
| **Propósito** | Enviar sugerencias de libros para futuros ciclos. |
| **Precondiciones** | Autenticado e inscrito en el club. |
| **Postcondiciones**| Registro en `sugerencias_lecturas` con estado inicial `pending`. |
| **Flujos Alternativos**| - Control de abuso mediante Rate Limiting (HTTP 429). |

### CU-18: Votar por Próximas Lecturas

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Lector |
| **Propósito** | Participar en encuesta activa emitiendo voto irreversible. |
| **Precondiciones** | Votación en estado `active` y sin voto previo del usuario. |
| **Postcondiciones**| Registro en `votos_lecturas` asociado al `votacion_id` y bloqueo de interfaz para nuevos votos. |
| **Flujos Alternativos**| - Bloqueo de intento de voto doble gestionado por Unique Constraint. |

### CU-19: Consultar Perfil y Progresión

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Lector |
| **Propósito** | Visualizar nivel, XP e insignias. |
| **Precondiciones** | Usuario autenticado. |
| **Postcondiciones**| Actualización de interfaz consumiendo datos de `usuarios` e `insignias` (solo lectura). |
| **Flujos Alternativos**| - Exploración de metadatos del estándar OpenBadges al interactuar con la insignia. |

### CU-20: Registrar Avance de Lectura

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Lector |
| **Propósito** | Registrar el progreso de la lectura actual ingresando la página en la que se encuentra. La app preguntará periódicamente o el usuario puede registrar su avance de manera manual. |
| **Precondiciones** | El usuario debe estar autenticado y tener una lectura activa. La lectura (libro) debe tener registrado el metadato "número de páginas". |
| **Postcondiciones**| Se registra el número de página actual en la tabla `avances_lectura`, permitiendo calcular el porcentaje de avance de la lectura. |
| **Flujos Alternativos**| - La app emite un recordatorio periódico (notificación) para preguntar por el avance.<br>- El usuario ingresa un número de página superior al total de páginas del libro (el sistema muestra error de validación). |
