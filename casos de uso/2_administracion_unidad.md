# 🏛️ 2. Administración de Unidad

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
