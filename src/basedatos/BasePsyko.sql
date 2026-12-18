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
  Id_carta INT NOT NULL,
  Atq      INT NOT NULL,
  Vid      INT NOT NULL,
  Vel      INT NOT NULL,
  Id_tipo  INT NOT NULL,
  CONSTRAINT PK_Criatura PRIMARY KEY (Id_carta),
  CONSTRAINT FK_Criatura_Carta FOREIGN KEY (Id_carta) REFERENCES Cartas(Id_carta),
  CONSTRAINT FK_Criatura_Tipo FOREIGN KEY (Id_tipo) REFERENCES Tipos(Id_tipo)
);

CREATE TABLE IF NOT EXISTS Hechizos (
  Id_carta INT NOT NULL,
  Efecto   VARCHAR(60) NOT NULL,
  CONSTRAINT PK_Hechizo PRIMARY KEY (Id_carta),
  CONSTRAINT FK_Hechizo_Carta FOREIGN KEY (Id_carta) REFERENCES Cartas(Id_carta)
);
