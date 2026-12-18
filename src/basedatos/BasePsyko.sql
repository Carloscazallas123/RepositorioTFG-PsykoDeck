DROP DATABASE IF EXISTS BasePsyko;
CREATE DATABASE IF NOT EXISTS BasePsyko
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE BasePsyko;

CREATE TABLE IF NOT EXISTS Usuarios (
  Id_usuario     INT  NOT NULL AUTO_INCREMENT COMMENT 'Identificador del usuario',
  Nombre         VARCHAR(60)  NOT NULL COMMENT 'Nombre del usuario',
  Password_hash  VARCHAR(255) NOT NULL COMMENT 'Hash de la contraseña',
  Email          VARCHAR(100) NOT NULL COMMENT 'Correo electrónico del usuario',
  Flower       ENUM('Afterline','Redline','BlackLine') NULL COMMENT 'Flor del usuario',
  Fragment_soul  INT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Fragmentos de alma',
  CONSTRAINT pk_usuario PRIMARY KEY (id_usuario)
);

CREATE TABLE IF NOT EXISTS Tipos (
  Id_tipo INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador del tipo',
  Nombre VARCHAR(20) NOT NULL COMMENT 'Nombre del Tipo',
  CONSTRAINT Pk_Id_tipo PRIMARY KEY (Id_tipo)
);

CREATE TABLE IF NOT EXISTS Criaturas (
  Id_criatura INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador de la criatura',
  Urlimg VARCHAR(2000) NOT NULL COMMENT 'Ruta de la Imagen',
  Nombre VARCHAR(60) NOT NULL COMMENT 'Nombre  de la criatura',
  Atq INT NOT NULL COMMENT 'Ataque de la criatura',
  Vid INT NOT NULL COMMENT 'Vida de la criatura',
  Vel INT NOT NULL COMMENT 'Velocidad de la criatura',
  Psique INT NOT NULL COMMENT 'Psique de la criatura',
  Id_tipo INT NOT NULL COMMENT 'Identificador del tipo',
  CONSTRAINT PK_Id_criatura PRIMARY KEY (Id_criatura),
  CONSTRAINT FK_Id_tipo FOREIGN KEY (Id_tipo) REFERENCES Tipos(Id_tipo)
);

CREATE TABLE IF NOT EXISTS Hechizos (
 Id_Hechizo INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador del hechizo',
 Urlimg VARCHAR(2000) NOT NULL COMMENT 'Ruta de la Imagen',
 Nombre Varchar(60) NOT NULL COMMENT 'Nombre del Hechizo',
 Efecto Varchar(60) NOT NULL COMMENT 'Efecto del Hechizo',
 Psique INT NOT NULL COMMENT 'Psique de la criatura',
 CONSTRAINT Pk_Id_Hechizo PRIMARY KEY (Id_Hechizo)
);

-- CREATE TABLE IF NOT EXISTS Cartas (
 --
-- );





