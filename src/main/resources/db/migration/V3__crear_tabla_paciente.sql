CREATE TABLE paciente (
    id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre   VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    dni      VARCHAR(15)  NOT NULL,
    email    VARCHAR(150) NOT NULL,
    telefono VARCHAR(30),

    CONSTRAINT uk_paciente_dni UNIQUE (dni),
    CONSTRAINT uk_paciente_email UNIQUE (email)
);
