CREATE TABLE turno (
    id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    profesional_id    BIGINT      NOT NULL,
    paciente_id       BIGINT      NOT NULL,
    fecha_hora_inicio TIMESTAMP   NOT NULL,
    fecha_hora_fin    TIMESTAMP   NOT NULL,
    estado            VARCHAR(20) NOT NULL DEFAULT 'RESERVADO',

    CONSTRAINT fk_turno_profesional FOREIGN KEY (profesional_id) REFERENCES profesional (id),
    CONSTRAINT fk_turno_paciente FOREIGN KEY (paciente_id) REFERENCES paciente (id),
    CONSTRAINT ck_turno_rango_horario CHECK (fecha_hora_fin > fecha_hora_inicio),
    CONSTRAINT ck_turno_estado CHECK (estado IN ('RESERVADO', 'CONFIRMADO', 'CANCELADO', 'AUSENTE', 'ATENDIDO'))
);

-- Agenda de un profesional: búsqueda por profesional y rango de fechas.
CREATE INDEX idx_turno_profesional_inicio ON turno (profesional_id, fecha_hora_inicio);
CREATE INDEX idx_turno_paciente ON turno (paciente_id);
