--Integrantes equipo:
--Laura Daniela Medina, Sergio Beltrán Ruiz, Najhery Soler Maldonado

-- TABLA: DUEÑO
CREATE TABLE DUENO (
    cedula          VARCHAR(20) PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    direccion       VARCHAR(150) NOT NULL
);

-- TABLA: MASCOTA
CREATE TABLE MASCOTA (
    id_mascota          INT PRIMARY KEY,
    nombre              VARCHAR(50) NOT NULL,
    especie             VARCHAR(50) NOT NULL,
    raza                VARCHAR(50) NOT NULL,
    fecha_nacimiento    DATE NOT NULL,
    cedula_dueno        VARCHAR(20) NOT NULL,
    FOREIGN KEY (cedula_dueno) REFERENCES DUENO(cedula)
);

-- TABLA: VETERINARIO
CREATE TABLE VETERINARIO (
    cedula          VARCHAR(20) PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    especialidad    VARCHAR(100) NOT NULL
);


-- TABLA: CITA
CREATE TABLE CITA (
    id_cita             INT PRIMARY KEY,
    fecha               DATE NOT NULL,
    hora                VARCHAR(10) NOT NULL,
    motivo              VARCHAR(200) NOT NULL,
    id_mascota          INT NOT NULL,
    cedula_veterinario  VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES MASCOTA(id_mascota),
    FOREIGN KEY (cedula_veterinario) REFERENCES VETERINARIO(cedula)
);


-- TABLA: DIAGNOSTICO  (entidad débil de CITA)
CREATE TABLE DIAGNOSTICO (
    id_cita         INT PRIMARY KEY,
    descripcion     VARCHAR(500) NOT NULL,
    FOREIGN KEY (id_cita) REFERENCES CITA(id_cita)
);


-- TABLA: MEDICAMENTO
CREATE TABLE MEDICAMENTO (
    id_medicamento  INT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    descripcion     VARCHAR(200)
);


-- TABLA: HISTORIAL_VACUNACION  (entidad débil de MASCOTA)
CREATE TABLE HISTORIAL_VACUNACION (
    id_mascota          INT NOT NULL,
    fecha               DATE NOT NULL,
    tipo_vacuna         VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_mascota),
    FOREIGN KEY (id_mascota) REFERENCES MASCOTA(id_mascota)
);

