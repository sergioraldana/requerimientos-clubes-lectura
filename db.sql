// 1. UNIDADES (TENANTS / SPATIE TEAMS)
Table unidades {
  id char(26) [pk]
  nombre varchar(255)
  slug varchar(255) [unique]
  logo varchar(255) [null]
  abreviatura varchar(50)
  tipo ENUM('administrativa', 'academica')
  es_activo boolean [default: true]
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp [null]
  created_by char(26)
  updated_by char(26)
}

// 2. USUARIOS
Table usuarios {
  id char(26) [pk]
  nombre_completo varchar(255)
  email varchar(255) [unique]
  email_verified_at timestamp [null]
  password varchar(255)
  telefono varchar(50) [null]
  remember_token varchar(100) [null]
  
  identificacion_numero varchar(50)
  identificacion_tipo varchar(50)
  identificacion_pais_origen varchar(100)
  
  carnet_usac varchar(20) [unique, null]
  vinculacion_usac ENUM('estudiante', 'egresado', 'docente', 'administrativo', 'externo')
  ruta_imagen varchar(255)
  xp_acumulada int [default: 0]
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp [null]
}

// 3. TOKENS DE ACCESO API (Laravel Sanctum)
Table personal_access_tokens {
  id char(26) [pk]
  tokenable_type varchar(255)
  tokenable_id char(26)
  name varchar(255)
  token varchar(64) [unique]
  abilities text [null]
  last_used_at timestamp [null]
  expires_at timestamp [null]
  created_at timestamp
  updated_at timestamp
}

// 4. VINCULACIÓN USUARIO - UNIDAD (Tenant Access)
Table unidad_usuario {
  unidad_id char(26) [pk]
  usuario_id char(26) [pk]
  fecha_inscripcion timestamp
}

// 5. SPATIE ROLES & PERMISSIONS
Table roles {
  id char(26) [pk]
  name varchar(255)
  guard_name varchar(255)
  created_at timestamp
  updated_at timestamp
}

Table permissions {
  id char(26) [pk]
  name varchar(255)
  guard_name varchar(255)
  created_at timestamp
  updated_at timestamp
}

Table model_has_roles {
  role_id char(26)
  model_type varchar(255)
  model_id char(26)
  unidad_id char(26)
}

Table model_has_permissions {
  permission_id char(26)
  model_type varchar(255)
  model_id char(26)
  unidad_id char(26)
}

Table role_has_permissions {
  permission_id char(26)
  role_id char(26)
}

// 6. CLUBES, SESIONES, ASISTENCIAS Y MIEMBROS
Table clubes {
  id char(26) [pk]
  unidad_id char(26)
  nombre varchar(255)
  descripcion text
  enlace_comunicacion varchar(255)
  es_activo boolean
  capacidad_maxima int [null]
  exclusivo_estudiantes boolean [default: false]
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp [null]
  created_by char(26)
  updated_by char(26)
}

Table club_usuario {
  club_id char(26) [pk]
  usuario_id char(26) [pk]
  fecha_inscripcion timestamp
}

Table club_moderador {
  club_id char(26) [pk]
  usuario_id char(26) [pk]
  fecha_asignacion timestamp
}

Table sesiones {
  id char(26) [pk]
  club_id char(26)
  titulo varchar(255)
  fecha_programada timestamp
  hora_inicio timestamp
  hora_finalizacion timestamp
  modalidad varchar(50)
  ubicacion_url varchar(255)
  estado varchar(50) [note: 'programada, en_curso, finalizada, cancelada']
  created_at timestamp
  updated_at timestamp
  created_by char(26)
  updated_by char(26)
}

Table asistencias {
  id char(26) [pk]
  sesion_id char(26)
  usuario_id char(26)
  fecha_escaneo timestamp
  metodo_registro varchar(50) [note: 'qr, otp_manual']
  xp_otorgada int
  created_by char(26)
}

// 7. FOROS DE DISCUSIÓN
Table foros_temas {
  id char(26) [pk]
  club_id char(26)
  titulo varchar(255)
  contenido_inicial text
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp [null]
}

Table foros_mensajes {
  id char(26) [pk]
  tema_id char(26)
  usuario_id char(26)
  contenido text
  es_respuesta_aceptada boolean [default: false]
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp [null]
}

// 8. SUGERENCIAS, VOTACIONES Y LECTURAS
Table sugerencias_lecturas {
  id char(26) [pk]
  usuario_id char(26)
  club_id char(26)
  titulo varchar(255)
  autor varchar(255)
  justificacion text
  estado varchar(50) [default: 'pending', note: 'pending, approved, rejected']
  motivo_rechazo text [null]
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp [null]
}

Table votaciones {
  id char(26) [pk]
  club_id char(26)
  titulo varchar(255)
  fecha_inicio timestamp
  fecha_fin timestamp
  estado varchar(50) [default: 'scheduled', note: 'scheduled, active, closed']
  sugerencia_ganadora_id char(26) [null]
  created_at timestamp
  updated_at timestamp
}

Table opciones_votacion {
  votacion_id char(26) [pk]
  sugerencia_id char(26) [pk]
}

Table votos_lecturas {
  id char(26) [pk]
  votacion_id char(26)
  usuario_id char(26)
  sugerencia_id char(26)
  created_at timestamp
}

Table lecturas_unidad {
  id char(26) [pk]
  unidad_id char(26)
  sugerencia_id char(26)
  estado_activa boolean
  created_at timestamp
  updated_at timestamp
}

// 9. DIPLOMAS Y CERTIFICACIONES
Table plantillas_diplomas {
  id char(26) [pk]
  nombre varchar(255)
  background_url varchar(255)
  config_json json
  created_at timestamp
  updated_at timestamp
}

Table diplomas_club {
  id char(26) [pk]
  club_id char(26) [unique]
  plantilla_id char(26)
  texto_personalizado text
  created_at timestamp
}

Table certificaciones_usuarios {
  id char(26) [pk]
  usuario_id char(26)
  club_id char(26)
  token_id varchar(255) [unique]
  hash_blockchain varchar(255)
  url_archivo varchar(255)
  fecha_emision timestamp
  es_revocado boolean [default: false]
  motivo_revocacion text [null]
}

// 10. GAMIFICACIÓN, OPEN BADGES Y CONFIGURACIÓN GLOBAL
Table reglas_gamificacion {
  id char(26) [pk]
  accion varchar(255) [unique, note: 'ej: asistencia_qr, propuesta_aprobada']
  puntos_otorgados int
  descripcion text
  updated_at timestamp
  updated_by char(26)
}

Table niveles_gamificacion {
  id char(26) [pk]
  nombre varchar(255)
  xp_requerida int
  orden int
}

Table insignias {
  id char(26) [pk]
  unidad_id char(26) [null]
  nombre varchar(255)
  descripcion text
  ruta_imagen varchar(255)
  xp_requerida int
  metadata_openbadge json
  es_activa boolean [default: true]
  created_at timestamp
  updated_at timestamp
  created_by char(26)
  updated_by char(26)
}

Table usuario_insignias {
  usuario_id char(26) [pk]
  insignia_id char(26) [pk]
  fecha_obtencion timestamp
  evidencia_url varchar(255)
}

Table bitacora_xp {
  id char(26) [pk]
  usuario_id char(26)
  cantidad_xp int
  motivo varchar(255)
  modelo_relacionado varchar(255)
  id_relacionado char(26)
  created_at timestamp
}

// 11. SISTEMA DE NOTIFICACIONES
Table notifications {
  id char(36) [pk]
  type varchar(255)
  notifiable_type varchar(255)
  notifiable_id char(26)
  data text
  read_at timestamp [null]
  created_at timestamp
  updated_at timestamp
}

// RELACIONES
Ref: unidad_usuario.unidad_id > unidades.id
Ref: unidad_usuario.usuario_id > usuarios.id

Ref: model_has_roles.role_id > roles.id
Ref: model_has_permissions.permission_id > permissions.id
Ref: model_has_roles.unidad_id > unidades.id
Ref: model_has_permissions.unidad_id > unidades.id
Ref: role_has_permissions.role_id > roles.id
Ref: role_has_permissions.permission_id > permissions.id

Ref: clubes.unidad_id > unidades.id
Ref: club_usuario.club_id > clubes.id
Ref: club_usuario.usuario_id > usuarios.id
Ref: club_moderador.club_id > clubes.id
Ref: club_moderador.usuario_id > usuarios.id

Ref: sesiones.club_id > clubes.id
Ref: asistencias.sesion_id > sesiones.id
Ref: asistencias.usuario_id > usuarios.id

Ref: foros_temas.club_id > clubes.id
Ref: foros_mensajes.tema_id > foros_temas.id
Ref: foros_mensajes.usuario_id > usuarios.id

Ref: sugerencias_lecturas.usuario_id > usuarios.id
Ref: sugerencias_lecturas.club_id > clubes.id

Ref: votaciones.club_id > clubes.id
Ref: votaciones.sugerencia_ganadora_id - sugerencias_lecturas.id
Ref: opciones_votacion.votacion_id > votaciones.id
Ref: opciones_votacion.sugerencia_id > sugerencias_lecturas.id

Ref: votos_lecturas.votacion_id > votaciones.id
Ref: votos_lecturas.usuario_id > usuarios.id
Ref: votos_lecturas.sugerencia_id > sugerencias_lecturas.id

Ref: lecturas_unidad.unidad_id > unidades.id
Ref: lecturas_unidad.sugerencia_id > sugerencias_lecturas.id

Ref: diplomas_club.club_id - clubes.id
Ref: diplomas_club.plantilla_id > plantillas_diplomas.id
Ref: certificaciones_usuarios.usuario_id > usuarios.id
Ref: certificaciones_usuarios.club_id > clubes.id

Ref: insignias.unidad_id > unidades.id
Ref: usuario_insignias.usuario_id > usuarios.id
Ref: usuario_insignias.insignia_id > insignias.id
Ref: bitacora_xp.usuario_id > usuarios.id