# 📚 Especificación de Casos de Uso

A continuación se detallan los casos de uso estructurados por módulos del sistema, en base a los roles de los distintos actores. Todos los casos de uso han sido diseñados tomando en cuenta las entidades de la base de datos (`db.sql`).

---

## 🏗️ 1. Administración Central

### CU-01: Gestionar Nodos Gestores

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador Biblioteca Central |
| **Propósito** | Permite crear, editar, visualizar y deshabilitar los espacios de trabajo independientes para cada Unidad Académica dentro del sistema multitenant. |
| **Precondiciones** | El actor debe haber iniciado sesión en el Panel Administrativo Web con rol de "Super Admin". |
| **Postcondiciones**| Se actualiza la información en la tabla `unidades`. Si es creación, se genera el identificador único (ULID) que aislará los datos. |
| **Flujo Principal** | 1. Accede al módulo "Nodos Gestores".<br>2. El sistema renderiza la tabla con las unidades existentes.<br>3. Selecciona "Nuevo Nodo Gestor".<br>4. Completa el formulario (Nombre, Slug/Abreviatura, Tipo y Estado).<br>5. Hace clic en "Crear".<br>6. El sistema valida la información.<br>7. Se inserta el registro en la base de datos.<br>8. El sistema muestra notificación de éxito. |
| **Flujos Alternativos**| **A. Edición:** Selecciona editar, modifica datos y guarda.<br>**B. Deshabilitación (Soft Delete):** Selecciona deshabilitar; el sistema cambia el estado sin borrar datos históricos.<br>**C. Error de validación:** El sistema detiene el flujo si hay datos duplicados. |

### CU-02: Gestionar Cuentas de Administradores de Unidad

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador Biblioteca Central |
| **Propósito** | Crear, editar y suspender credenciales para administrar una Unidad Académica, vinculándolos a su nodo. |
| **Precondiciones** | Autenticado como "Super Admin" y la Unidad Académica debe existir. |
| **Postcondiciones**| Se registra el usuario en `usuarios`, se le asigna el rol mediante Spatie Permissions y se vincula a la unidad en `unidad_usuario`. |
| **Flujos Alternativos**| - Edición de administrador.<br>- Suspensión de acceso (baja lógica).<br>- Validación de correo duplicado.<br>- Falla en envío de credenciales. |

### CU-03: Configurar Sistema de Gamificación

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador Biblioteca Central |
| **Propósito** | Definir reglas, puntos (XP) por acciones, umbrales de niveles y catálogo de insignias (OpenBadges). |
| **Precondiciones** | Autenticado como "Super Admin". |
| **Postcondiciones**| Se actualizan los parámetros en las tablas `reglas_gamificacion` y `niveles_gamificacion`. |
| **Flujos Alternativos**| - Validación de secuencialidad lógica en los umbrales de niveles. |

### CU-04: Consultar Dashboard Estadístico Global

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador Biblioteca Central |
| **Propósito** | Visualizar KPIs consolidados (lectores, asistencia, clubes activos) sin filtro de unidad. |
| **Precondiciones** | Autenticado como "Super Admin". |
| **Postcondiciones**| Presentación de información estadística (solo lectura). |
| **Flujos Alternativos**| - Exportación de reportes a CSV/PDF.<br>- Manejo de filtros sin resultados. |

---

## 🏛️ 2. Administración de Unidad

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle

actor "Administrador de Unidad" as AdminUnidad

rectangle "Módulo Administrativo Web" {
    usecase "Gestionar clubes de\nlectura" as CU5
    usecase "Gestionar moderadores" as CU6
    usecase "Aprobar sugerencias de\nlectura" as CU7
    usecase "Consultar estadísticas de\nunidad" as CU8
    usecase "Firmar diplomas" as CU9
}

AdminUnidad --> CU5
AdminUnidad --> CU6
AdminUnidad --> CU7
AdminUnidad --> CU8
AdminUnidad --> CU9
@enduml
```

### CU-05: Gestionar Clubes de Lectura

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador de Unidad |
| **Propósito** | Creación, edición y cambio de estado de clubes de lectura de su unidad. |
| **Precondiciones** | Autenticado con rol "Admin de Unidad" y vinculado a una unidad. |
| **Postcondiciones**| Registro en la tabla `clubes` inyectando automáticamente el `unidad_id`. |
| **Flujos Alternativos**| - Edición de club.<br>- Cambio de estado (inactivación).<br>- Error de validación de URLs. |

### CU-06: Gestionar Moderadores

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador de Unidad |
| **Propósito** | Registrar y asignar usuarios con rol de "Moderador" a clubes específicos. |
| **Precondiciones** | Autenticado, vinculado a una unidad y con clubes creados. |
| **Postcondiciones**| Creación en `usuarios`, asignación de rol y vinculación directa a través de la tabla `club_moderador`. |
| **Flujos Alternativos**| - Reasignación de clubes.<br>- Suspensión de acceso.<br>- Validación de correo en uso. |

### CU-07: Aprobar Sugerencias de Lectura

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador de Unidad |
| **Propósito** | Revisar, aprobar o rechazar propuestas de libros enviadas por lectores. |
| **Precondiciones** | Autenticado, con rol correspondiente y existencia de sugerencias en estado pendiente. |
| **Postcondiciones**| Actualización del campo `estado` en `sugerencias_lecturas` a `approved` o `rejected`, registrando el `motivo_rechazo` si aplica. |
| **Flujos Alternativos**| - Edición previa a la aprobación.<br>- Rechazo con retroalimentación.<br>- Manejo de estado vacío. |

### CU-08: Consultar Estadísticas de la Unidad

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador de Unidad |
| **Propósito** | Visualizar KPIs estrictamente restringidos a su unidad académica. |
| **Precondiciones** | Autenticado y vinculado a una unidad. |
| **Postcondiciones**| Visualización de datos aplicando Global Scopes en las consultas SQL. |
| **Flujos Alternativos**| - Exportación de reportes locales.<br>- Vista de estado inicial sin datos. |

### CU-09: Firmar Diplomas

| Atributo | Descripción |
| :--- | :--- |
| **Actores** | Administrador de Unidad |
| **Propósito** | Firmar electrónicamente diplomas de participación utilizando blockchain. |
| **Precondiciones** | Autenticado y vinculado a una unidad. |
| **Postcondiciones**| Registro en `certificaciones_usuarios` y emisión del documento. |
| **Flujos Alternativos**| - Creación y configuración de plantillas mediante JSON en `plantillas_diplomas`. |

---

## 👥 3. Operación de Clubes de Lectura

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

---

## 📱 4. Aplicación Móvil (Lector)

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