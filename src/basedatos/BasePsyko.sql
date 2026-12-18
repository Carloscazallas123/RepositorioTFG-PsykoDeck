DROP DATABASE IF EXISTS BasePsyko;
CREATE DATABASE IF NOT EXISTS BasePsyko
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE BasePsyko;

CREATE TABLE IF NOT EXISTS Usuarios (
  Id_usuario     INT NOT NULL AUTO_INCREMENT,
  Nombre         VARCHAR(60) NOT NULL,
  Password_hash  VARCHAR(255) NOT NULL,
  Email          VARCHAR(100) NOT NULL,
  Flower         ENUM('Afterline','Redline','BlackLine') NULL,
  Fragment_soul  INT UNSIGNED NOT NULL DEFAULT 0,
  CONSTRAINT PK_Usuario PRIMARY KEY (Id_usuario)
);

CREATE TABLE IF NOT EXISTS Tipos (
  Id_tipo INT NOT NULL AUTO_INCREMENT,
  Nombre  VARCHAR(20) NOT NULL,
  CONSTRAINT PK_Tipo PRIMARY KEY (Id_tipo)
);

CREATE TABLE IF NOT EXISTS Cartas (
  Id_carta   INT NOT NULL AUTO_INCREMENT,
  Tipo_carta ENUM('CRIATURA','HECHIZO') NOT NULL,
  Urlimg     VARCHAR(2000) NOT NULL,
  Nombre     VARCHAR(60) NOT NULL,
  Psique     INT NOT NULL,
  CONSTRAINT PK_Carta PRIMARY KEY (Id_carta)
);

CREATE TABLE IF NOT EXISTS Criaturas (
  Id_criatura INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador de la criatura',
  Atq      INT NOT NULL COMMENT 'Ataque de la criatura',
  Vid      INT NOT NULL COMMENT 'Vida de la criatura',
  Vel      INT NOT NULL COMMENT 'Velocidad de la criatura',
  Id_tipo  INT NOT NULL COMMENT 'Identificador de su tipo',
  Id_carta INT NULL COMMENT 'Identifcador de la Carta',
  CONSTRAINT PK_Criatura PRIMARY KEY (Id_criatura),
  CONSTRAINT FK_Criatura_Carta FOREIGN KEY (Id_carta) REFERENCES Cartas(Id_carta),
  CONSTRAINT FK_Criatura_Tipo FOREIGN KEY (Id_tipo) REFERENCES Tipos(Id_tipo)
);

CREATE TABLE IF NOT EXISTS Hechizos (
  Id_Hechizo INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador del Hechizo',
  Efecto   VARCHAR(60) NOT NULL COMMENT 'Efecto de la carta',
  Id_carta INT NULL COMMENT 'Identificador de la carta',
  CONSTRAINT PK_Hechizo PRIMARY KEY (Id_Hechizo),
  CONSTRAINT FK_Hechizo_Carta FOREIGN KEY (Id_carta) REFERENCES Cartas(Id_carta)
);

CREATE TABLE IF NOT EXISTS Escenarios (
 Id_Escenario INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador del escenario',
 Nombre VARCHAR(50) NOT NULL COMMENT 'Nombre del escenario',
 Descripcion VARCHAR(500) NOT NULL COMMENT 'Descripcion del escenario',
 CONSTRAINT PK_Escenario PRIMARY KEY (Id_Escenario)
);


CREATE TABLE IF NOT EXISTS Objetos (
 ID_

);