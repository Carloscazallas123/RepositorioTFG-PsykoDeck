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
) COMMENT 'Tabla de los Usuarios';

CREATE TABLE IF NOT EXISTS Tipos (
  Id_tipo INT NOT NULL AUTO_INCREMENT,
  Nombre  VARCHAR(20) NOT NULL,
  CONSTRAINT PK_Tipo PRIMARY KEY (Id_tipo)
) COMMENT 'Tabla de los Tipos';

CREATE TABLE IF NOT EXISTS Cartas (
  Id_carta   INT NOT NULL AUTO_INCREMENT,
  Tipo_carta ENUM('CRIATURA','HECHIZO') NOT NULL,
  Urlimg     VARCHAR(2000) NOT NULL,
  Nombre     VARCHAR(60) NOT NULL,
  Psique     INT NOT NULL,
  CONSTRAINT PK_Carta PRIMARY KEY (Id_carta)
) COMMENT 'Tabla de las Cartas';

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
) COMMENT 'Tabla de las Criaturas';

CREATE TABLE IF NOT EXISTS Hechizos (
  Id_Hechizo INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador del Hechizo',
  Efecto   VARCHAR(60) NOT NULL COMMENT 'Efecto de la carta',
  Id_carta INT NULL COMMENT 'Identificador de la carta',
  CONSTRAINT PK_Hechizo PRIMARY KEY (Id_Hechizo),
  CONSTRAINT FK_Hechizo_Carta FOREIGN KEY (Id_carta) REFERENCES Cartas(Id_carta)
) COMMENT 'Tabla de los Hechicos';

CREATE TABLE IF NOT EXISTS Escenarios (
 Id_Escenario INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador del escenario',
 Nombre VARCHAR(50) NOT NULL COMMENT 'Nombre del escenario',
 Descripcion VARCHAR(500) NOT NULL COMMENT 'Descripcion del escenario',
 CONSTRAINT PK_Escenario PRIMARY KEY (Id_Escenario)
) COMMENT 'Tabla de los escenarios';


CREATE TABLE IF NOT EXISTS Objetos (
 Id_Objeto INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador de los objetos',
 Nombre VARCHAR(50) NOT NULL COMMENT 'Nombre del objeto',
 Descripcion VARCHAR(120) NOT NULL COMMENT 'Descripcion del objeto',
 Coste INT NOT NULL COMMENT 'Costo del Objeto',
 CONSTRAINT Pk_Id_Objetos PRIMARY KEY (Id_Objeto)
) COMMENT 'Tabla de los Objetos';

CREATE TABLE IF NOT EXISTS Objetos_Usuarios (
 Id_Compra INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador de la compra',
 Id_Usuario INT NULL COMMENT 'Identificador del usuario',
 Id_Objeto INT NULL COMMENT 'Identificador del Objeto',
 CONSTRAINT PK_Id_Compra PRIMARY KEY (Id_Compra),
 CONSTRAINT FK_Id_Usuario FOREIGN KEY (Id_Usuario) REFERENCES Usuarios(Id_usuario),
 CONSTRAINT FK_Id_Objeto FOREIGN KEY (Id_Objeto) REFERENCES Objetos(Id_Objeto)
) COMMENT 'Tabla de las Compras de cada usuario';


CREATE TABLE IF NOT EXISTS Partida (
 Id_Partida INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador de la partida',
 Id_User1 INT NULL COMMENT 'Identificador del jugador 1',
 Id_User2 INT NULL COMMENT 'Identificador del jugador 2',
 Estado VARCHAR(30) NULL COMMENT 'Estado de la Partida',
 CONSTRAINT PK_Id_Partida PRIMARY KEY (Id_Partida),
 CONSTRAINT FK_Id_Player1 FOREIGN KEY (Id_User1) REFERENCES Usuarios(Id_usuario),
 CONSTRAINT FK_Id_Player2 FOREIGN KEY (Id_User2) REFERENCES Usuarios(Id_usuario)
) COMMENT 'Tabla de las partidas';
