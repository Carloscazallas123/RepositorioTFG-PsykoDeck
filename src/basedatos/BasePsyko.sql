CREATE DATABASE IF NOT EXISTS BasePsyko;
DROP DATABASE IF EXISTS BasePsyko;
CREATE DATABASE BasePsyko;
USE BasePsyko;

CREATE TABLE IF NOT EXISTS Usuario (
	id_Usuario INT NOT NULL AUTO_INCREMENT COMMENT 'Identificador del usuario',
    Nombre VARCHAR(60) NOT NULL COMMENT 'Nombre del usuario',
    Contr VARCHAR(60) NOT NULL COMMENT 'Contraseña del usuario',
    Gmail VARCHAR(100) NOT NULL COMMENT 'Correo Electronico del Usuario',
    Psique VARCHAR(50) NULL COMMENT 'La Psique del usuario (Afterline,Redline o BlackLine)',
    FragmentSoul INT NOT NULL COMMENT 'Fragmentos de alma del usuario que consigue en las partidas',
    CONSTRAINT Pk_id_Usuario PRIMARY KEY (id_Usuario)
);
