-- TABLA: QUIROFANO
CREATE TABLE QUIROFANO (
    id_quirofano     INT PRIMARY KEY,
    nombre           VARCHAR(100) NOT NULL,
    descripcion      VARCHAR(200)
);

-- TABLA: PROGRAMACION_CIRUGIA
-- Evita overbooking por medio de una UNIQUE constraint
CREATE TABLE PROGRAMACION_CIRUGIA (
    id_cirugia          INT PRIMARY KEY,
    id_mascota          INT NOT NULL,
    cedula_veterinario  VARCHAR(20) NOT NULL,
    id_quirofano        INT NOT NULL,
    fecha               DATE NOT NULL,
    hora_inicio         VARCHAR(5) NOT NULL,
    hora_fin            VARCHAR(5) NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES MASCOTA(id_mascota),
    FOREIGN KEY (cedula_veterinario) REFERENCES VETERINARIO(cedula),
    FOREIGN KEY (id_quirofano) REFERENCES QUIROFANO(id_quirofano),

    -- 1) Regla básica: inicio < fin
    CHECK (hora_inicio < hora_fin),

    -- 2) Regla anti-overbooking:
    CONSTRAINT unq_quirofano_fecha_horas UNIQUE (id_quirofano, fecha, hora_inicio, hora_fin)
);
