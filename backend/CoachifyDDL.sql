
create table if not exists rol (
    id_rol integer primary key autoincrement,
    nombre text not null unique
);

create table if not exists modalidad (
    id_modalidad integer primary key autoincrement,
    nombre text not null unique
);

create table if not exists especialidad (
    id_especialidad integer primary key autoincrement,
    nombre text not null unique
);

create table if not exists nivel_experiencia (
    id_nivel integer primary key autoincrement,
    nombre text not null unique
);

create table if not exists estado_reserva (
    id_estado integer primary key autoincrement,
    nombre text not null unique
);

create table if not exists lesiones (
    id_estado_lesiones integer primary key autoincrement,
    nombre text not null unique
);

create table if not exists usuario (
    id_usuario integer primary key autoincrement,
    id_rol integer not null,
    nombre text not null,
    apellido1 text not null,
    apellido2 text not null,
    email text not null unique,
    password_hash text not null,
    telefono text not null,
    ciudad text not null,
    fecha_registro text not null,
    foreign key (id_rol) references rol(id_rol)
);

create table if not exists entrenador (
    id_entrenador integer primary key autoincrement ,
    id_usuario integer not null unique,
    biografia text not null,
    titulacion text not null,
    anyos_experiencia integer not null,
    tarifa_hora real not null,
    valoracion_media real not null default 0.0,
    total_resenyas integer not null default 0,
    fortalezas_nlp text not null default '[]',
    foreign key (id_usuario) references usuario(id_usuario)
);

create table if not exists entrenador_modalidad (
    id_entrenador integer not null,
    id_modalidad integer not null,
    primary key (id_entrenador,id_modalidad),
    foreign key (id_entrenador) references entrenador (id_entrenador),
    foreign key (id_modalidad) references modalidad (id_modalidad)
);

create table if not exists entrenador_especialidad (
    id_entrenador integer not null,
    id_especialidad integer not null,
    es_principal integer not null,
    primary key (id_entrenador,id_especialidad),
    foreign key (id_entrenador) references entrenador(id_entrenador),
    foreign key (id_especialidad) references especialidad(id_especialidad)
);

create table if not exists disponibilidad (
    id_disponibilidad integer primary key autoincrement,
    id_entrenador integer not null,
    dia_semana integer not null,
    hora_inicio text not null,
    hora_fin text not null,
    UNIQUE (id_entrenador, dia_semana, hora_inicio, hora_fin),
    foreign key (id_entrenador) references entrenador(id_entrenador)

);

create unique index if not exists idx_entrenador_especialidad_principal
    on entrenador_especialidad(id_entrenador)
    where es_principal = 1;

create table if not exists cliente (
    id_cliente integer primary key autoincrement,
    id_usuario integer not null unique,
    id_especialidad_objetivo integer not null,
    id_modalidad_preferida integer,
    id_nivel_experiencia integer not null,
    id_lesiones integer not null,
    presupuesto real not null,
    foreign key (id_usuario) references usuario(id_usuario),
    foreign key (id_especialidad_objetivo) references especialidad(id_especialidad),
    foreign key (id_modalidad_preferida) references modalidad(id_modalidad),
    foreign key (id_nivel_experiencia) references nivel_experiencia(id_nivel),
    foreign key (id_lesiones) references lesiones(id_estado_lesiones)

);

CREATE TABLE IF NOT EXISTS reserva (
    id_reserva          INTEGER PRIMARY KEY AUTOINCREMENT,
    id_cliente          INTEGER NOT NULL,
    id_entrenador            INTEGER NOT NULL,
    id_modalidad        INTEGER NOT NULL,
    id_estado           INTEGER NOT NULL,
    fecha               TEXT NOT NULL,
    hora_inicio         TEXT NOT NULL,
    hora_fin            TEXT NOT NULL,
    precio_acordado     REAL NOT NULL,
    notas_cliente       TEXT,
    fecha_creacion      TEXT NOT NULL,
    FOREIGN KEY (id_cliente)   REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_entrenador)     REFERENCES entrenador(id_entrenador),
    FOREIGN KEY (id_modalidad) REFERENCES modalidad(id_modalidad),
    FOREIGN KEY (id_estado)    REFERENCES estado_reserva(id_estado)
);

create table if not exists resenya (
    id_resena       INTEGER PRIMARY KEY AUTOINCREMENT,
    id_reserva      INTEGER NOT NULL UNIQUE,
    id_cliente      INTEGER NOT NULL,
    id_entrenador        INTEGER NOT NULL,
    puntuacion      INTEGER NOT NULL,
    comentario      TEXT NOT NULL,
    etiqueta_nlp    TEXT,
    fecha_resena    TEXT NOT NULL ,
    FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_entrenador)   REFERENCES entrenador(id_entrenador)
);

create index if not exists idx_usuario_email on usuario(email);
create index if not exists idx_entrenador_tarifa on entrenador(tarifa_hora,valoracion_media);
create index if not exists idx_reserva_agenda on reserva(id_entrenador, fecha, hora_inicio);
create index if not exists idx_reserva_cliente on reserva(id_cliente, id_estado);
create index if not exists idx_resenya_entrenador on resenya(id_entrenador, fecha_resena);

