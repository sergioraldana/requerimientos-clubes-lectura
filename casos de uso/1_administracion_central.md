# 🏗️ 1. Administración Central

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
