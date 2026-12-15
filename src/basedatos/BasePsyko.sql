CREATE DATABASE IF NOT EXISTS BasePsyko
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE BasePsyko;

CREATE TABLE IF NOT EXISTS Usuario (
  id_usuario     INT  NOT NULL AUTO_INCREMENT COMMENT 'Identificador del usuario',
  nombre         VARCHAR(60)  NOT NULL COMMENT 'Nombre del usuario',
  password_hash  VARCHAR(255) NOT NULL COMMENT 'Hash de la contraseña',
  email          VARCHAR(100) NOT NULL COMMENT 'Correo electrónico del usuario',
  psique         ENUM('Afterline','Redline','BlackLine') NULL COMMENT 'Psique del usuario',
  fragment_soul  INT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Fragmentos de alma',
  CONSTRAINT pk_usuario PRIMARY KEY (id_usuario)
);





