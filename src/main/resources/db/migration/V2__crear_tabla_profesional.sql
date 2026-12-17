CREATE TABLE profesional (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    apellido        VARCHAR(100) NOT NULL,
    matricula       VARCHAR(30)  NOT NULL,
    especialidad_id BIGINT       NOT NULL,

    CONSTRAINT uk_profesional_matricula UNIQUE (matricula),
    CONSTRAINT fk_profesional_especialidad FOREIGN KEY (especialidad_id) REFERENCES especialidad (id)
);

CREATE INDEX idx_profesional_especialidad ON profesional (especialidad_id);
