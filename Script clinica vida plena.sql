CREATE DATABASE IF NOT EXISTS clinica_vida_plena;
USE clinica_vida_plena;

CREATE TABLE pacientes (
id_paciente INT PRIMARY KEY AUTO_INCREMENT,
documento VARCHAR(20) NOT NULL UNIQUE,
nombres VARCHAR(100) NOT NULL,
apellidos VARCHAR(100) NOT NULL,
telefono VARCHAR(20),
fecha_nacimiento DATE
);

CREATE TABLE especialidades (
id_especialidad INT PRIMARY KEY AUTO_INCREMENT,
nombre_especialidad VARCHAR(100) NOT NULL
);

CREATE TABLE servicios_medicos (
id_servicio_medico INT PRIMARY KEY AUTO_INCREMENT,
nombre_servicio VARCHAR(100) NOT NULL,
costo DECIMAL(10,2) NOT NULL
);

CREATE TABLE equipos_medicos (
id_equipo_medico INT PRIMARY KEY AUTO_INCREMENT,
nombre_equipo_medico VARCHAR(100) NOT NULL,
marca VARCHAR(100)
);

CREATE TABLE medicos (
id_medico INT PRIMARY KEY AUTO_INCREMENT,
documento VARCHAR(20) NOT NULL UNIQUE,
nombres VARCHAR(100) NOT NULL,
apellidos VARCHAR(100) NOT NULL,
telefono VARCHAR(20),
FK_id_especialidad INT NOT NULL,

CONSTRAINT fk_medicos_especialidades FOREIGN KEY (FK_id_especialidad) REFERENCES especialidades(id_especialidad)
);

CREATE TABLE servicios_equipos (
id_servicio_equipo INT PRIMARY KEY AUTO_INCREMENT,
FK_id_servicio_medico INT NOT NULL,
FK_id_equipo_medico INT NOT NULL,

CONSTRAINT fk_servicio_equipo_servicio_medico FOREIGN KEY (FK_id_servicio_medico) REFERENCES servicios_medicos(id_servicio_medico),
CONSTRAINT fk_servicio_equipo_equipo_medico FOREIGN KEY (FK_id_equipo_medico) REFERENCES equipos_medicos(id_equipo_medico)
);

CREATE TABLE citas (
id_cta INT PRIMARY KEY AUTO_INCREMENT,
fecha_cita DATE NOT NULL,
hora_cita TIME NOT NULL,
servicio VARCHAR(100),
FK_id_paciente INT NOT NULL,
FK_id_medico INT NOT NULL,
FK_id_servicio_medico INT NOT NULL,

CONSTRAINT fk_cita_paciente FOREIGN KEY (FK_id_paciente) REFERENCES pacientes(id_paciente),
CONSTRAINT fk_cita_medico FOREIGN KEY (FK_id_medico) REFERENCES medicos(id_medico),
CONSTRAINT fk_cita_servicio_medico FOREIGN KEY (FK_id_servicio_medico) REFERENCES servicios_medicos(id_servicio_medico)
);





