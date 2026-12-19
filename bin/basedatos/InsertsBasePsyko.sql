USE BasePsyko;

-- =========================
-- TIPOS
-- (Líneas: Afterline = Paz/Luz/Energía, RedLine = Dolor/Cruel/Culpa, BlackLine = Vacío/Oscuridad/Errante)
-- =========================
INSERT INTO Tipos (Nombre) VALUES
('Paz'),
('Luz'),
('Energía'),
('Dolor'),
('Cruel'),
('Culpa'),
('Vacío'),
('Oscuridad'),
('Errante');

SET @tipo_paz        = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Paz' LIMIT 1);
SET @tipo_luz        = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Luz' LIMIT 1);
SET @tipo_energia    = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Energía' LIMIT 1);
SET @tipo_dolor      = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Dolor' LIMIT 1);
SET @tipo_cruel      = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Cruel' LIMIT 1);
SET @tipo_culpa      = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Culpa' LIMIT 1);
SET @tipo_vacio      = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Vacío' LIMIT 1);
SET @tipo_oscuridad  = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Oscuridad' LIMIT 1);
SET @tipo_errante    = (SELECT Id_tipo FROM Tipos WHERE Nombre = 'Errante' LIMIT 1);

-- =========================
-- CARTAS (CRIATURAS) + CRIATURAS
-- Urlimg = '.' (imágenes pendientes de dibujo)
-- =========================

-- Thornich (Cruel)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Thornich', 9);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (18, 42, 58, @tipo_cruel, LAST_INSERT_ID());

-- Snaky (Energía)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Snaky', 5);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (14, 20, 65, @tipo_energia, LAST_INSERT_ID());

-- Mothark (Vacío)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Mothark', 5);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (15, 22, 70, @tipo_vacio, LAST_INSERT_ID());

-- Blodump (Culpa)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Blodump', 8);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (20, 36, 27, @tipo_culpa, LAST_INSERT_ID());

-- Blanfy (Paz)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Blanfy', 14);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (28, 55, 12, @tipo_paz, LAST_INSERT_ID());

-- Voobat (Dolor)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Voobat', 8);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (32, 18, 30, @tipo_dolor, LAST_INSERT_ID());

-- Flight (Luz)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Flight', 6);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (12, 32, 68, @tipo_luz, LAST_INSERT_ID());

-- Lucy (Oscuridad)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Lucy', 10);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (17, 45, 55, @tipo_oscuridad, LAST_INSERT_ID());

-- Warsould (Errante)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Warsould', 6);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (22, 22, 22, @tipo_errante, LAST_INSERT_ID());

-- Pint :) (Energía)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Pint :)', 15);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (15, 44, 99, @tipo_energia, LAST_INSERT_ID());

-- Zankoku (Cruel)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Zankoku', 14);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (20, 55, 15, @tipo_cruel, LAST_INSERT_ID());

-- SoulFlower (Luz)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'SoulFlower', 20);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (44, 44, 44, @tipo_luz, LAST_INSERT_ID());

-- Vormit (Dolor)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Vormit', 11);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (22, 35, 25, @tipo_dolor, LAST_INSERT_ID());

-- Prickpain (Culpa)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Prickpain', 13);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (17, 50, 22, @tipo_culpa, LAST_INSERT_ID());

-- Virtuecrane (Paz)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Virtuecrane', 12);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (22, 40, 55, @tipo_paz, LAST_INSERT_ID());

-- Moonwold (Oscuridad)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Moonwold', 17);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (39, 38, 44, @tipo_oscuridad, LAST_INSERT_ID());

-- Griphand (Vacío)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Griphand', 16);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (40, 40, 18, @tipo_vacio, LAST_INSERT_ID());

-- Floatyza (Errante)
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('CRIATURA', '.', 'Floatyza', 16);
INSERT INTO Criaturas (Atq, Vid, Vel, Id_tipo, Id_carta) VALUES (42, 32, 22, @tipo_errante, LAST_INSERT_ID());

-- =========================
-- CARTAS (HECHIZOS / HABILIDADES) + HECHIZOS
-- (Efecto resumido para ajustarse a VARCHAR(60) del esquema)
-- =========================

-- Básculo de Tyler
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('HECHIZO', '.', 'Básculo de Tyler', 8);
INSERT INTO Hechizos (Efecto, Id_carta) VALUES ('Cambia el escenario actual por uno aleatorio', LAST_INSERT_ID());

-- Cuchillo de Betra
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('HECHIZO', '.', 'Cuchillo de Betra', 9);
INSERT INTO Hechizos (Efecto, Id_carta) VALUES ('Daña a un enemigo y cura 50% de ese daño a un aliado', LAST_INSERT_ID());

-- Farola Afligida
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('HECHIZO', '.', 'Farola Afligida', 5);
INSERT INTO Hechizos (Efecto, Id_carta) VALUES ('Cura vida a criaturas Dolor/Culpa aliadas y roba 1 carta', LAST_INSERT_ID());

-- Espejo Roto
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('HECHIZO', '.', 'Espejo Roto', 5);
INSERT INTO Hechizos (Efecto, Id_carta) VALUES ('Sube ATQ de un Vacío aliado igual al daño acumulado', LAST_INSERT_ID());

-- Hoz Dorada
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('HECHIZO', '.', 'Hoz Dorada', 8);
INSERT INTO Hechizos (Efecto, Id_carta) VALUES ('Inflige 15 de daño a todas las criaturas enemigas', LAST_INSERT_ID());

-- Frasco de Niebla
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('HECHIZO', '.', 'Frasco de Niebla', 3);
INSERT INTO Hechizos (Efecto, Id_carta) VALUES ('Una criatura evita daño superefectivo este turno', LAST_INSERT_ID());

-- Conjuros Maléficos
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('HECHIZO', '.', 'Conjuros Maléficos', 6);
INSERT INTO Hechizos (Efecto, Id_carta) VALUES ('Cruel: daño sin bloqueo; si mata, recuperas 3 psique', LAST_INSERT_ID());

-- Miel Reluciente
INSERT INTO Cartas (Tipo_carta, Urlimg, Nombre, Psique) VALUES ('HECHIZO', '.', 'Miel Reluciente', 4);
INSERT INTO Hechizos (Efecto, Id_carta) VALUES ('Restaura 20 puntos de vida a una criatura aliada', LAST_INSERT_ID());

-- =========================
-- ESCENARIOS
-- =========================
INSERT INTO Escenarios (Nombre, Descripcion) VALUES
('Zona Emnublada',
 'Valle cubierto por una densa niebla donde habitan los seres de la BlackLine. (3 turnos) Se desactiva la tabla de ventajas/desventajas de tipo; todas las criaturas pierden Velocidad excepto Vacío y Errante; si hay al menos una criatura de Luz en tu campo, cura un 25% de la Vida Máxima a todos sus aliados al inicio de cada turno.'),
('Bosque Peligroso',
 'Bosque sembrado de trampas mortales donde acecha el cazador Hunter. (3 turnos) Al atacar, hay probabilidad de caer en una trampa y recibir como contraataque un 25% del daño causado; las criaturas de tipo Cruel ganan +8 de Ataque; al inicio del turno 2 del escenario, Hunter dispara a una criatura aleatoria del tablero infligiéndole daño masivo.'),
('Valle de la Luz',
 'Prado sagrado iluminado por la mística Flor del Afterline. (3 turnos) Se roban 4 cartas por turno en lugar de 2; las criaturas de tipo Paz ganan +12 de Vida Máxima; al inicio de cada turno, todas las criaturas en campo y ambos jugadores recuperan un 25% de su Vida.'),
('Vacío Oscuro',
 'Abismo sin fin repleto de ojos rojos que juzgan cada movimiento. (3 turnos) La atmósfera opresiva reduce el Ataque de todas las criaturas; las criaturas de tipo Culpa ganan Ataque y Velocidad pero su Vida Máxima se reduce; las criaturas de tipo Dolor no pueden atacar mientras este escenario esté activo.');
