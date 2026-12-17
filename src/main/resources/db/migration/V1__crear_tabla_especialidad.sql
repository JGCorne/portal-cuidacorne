CREATE TABLE especialidad (
    id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre           VARCHAR(100) NOT NULL,
    duracion_minutos INTEGER      NOT NULL,

    CONSTRAINT uk_especialidad_nombre UNIQUE (nombre),
    CONSTRAINT ck_especialidad_duracion_positiva CHECK (duracion_minutos > 0)
);
