<div align="center">

# 🃏 PsykoDeck

> *Un juego de cartas donde la psique es el recurso y la emoción es el arma.*

**Trabajo de Fin de Grado** · Carlos Chacón Cazallas

</div>

---

## 📑 Índice

- [🎯 El proyecto](#-el-proyecto)
- [💡 Contexto: la idea](#-contexto-la-idea)
  - [La premisa](#la-premisa)
  - [Las flores](#las-flores)
  - [Wiki y tienda](#wiki-y-tienda)
  - [Estudio de mercado](#estudio-de-mercado)
- [⚙️ Mecánicas de juego](#mecanicas-de-juego)
  - [Cartas, psique y criaturas](#cartas-psique-y-criaturas)
  - [Tipos de criaturas](#tipos-de-criaturas)
  - [Escenarios](#escenarios)
  - [Condición de victoria](#condición-de-victoria)
- [🎨 Dimensiones de arte e interfaz](#dimensiones-de-arte-e-interfaz)
- [📁 Estructura del repositorio](#-estructura-del-repositorio)
- [🗄️ Base de datos](#base-de-datos)
  - [Visión general](#visión-general)
  - [Modelo entidad-relación](#modelo-entidad-relación)
  - [Resumen de tablas](#resumen-de-tablas)
  - [1. Usuarios](#1-usuarios)
  - [2. Tipos](#2-tipos)
  - [3. Cartas](#3-cartas)
  - [4. Criaturas](#4-criaturas)
  - [5. Hechizos](#5-hechizos)
  - [6. Escenarios](#6-escenarios)
  - [7. Objetos](#7-objetos)
  - [8. Objetos_Usuarios](#8-objetos_usuarios)
  - [9. Partida](#9-partida)
  - [Resumen de relaciones](#resumen-de-relaciones)
- [🚀 Puesta en marcha de la base de datos](#-puesta-en-marcha-de-la-base-de-datos)
- [📚 Documentación de referencia](#-documentación-de-referencia)

---

## 🎯 El proyecto

**PsykoDeck** es un juego de cartas digital **1 contra 1** centrado en las luchas de criaturas, donde todo es impredecible y dinámico: las cartas que se reciben turno a turno y los escenarios que aparecen durante la partida condicionan continuamente la estrategia.

El ritmo de la partida busca asemejarse a la vida misma: una sucesión de acontecimientos ante los que el jugador debe actuar con las herramientas disponibles, reaccionando a emociones como la paz, el odio, el dolor o la indiferencia. Cada elemento del juego tiene un simbolismo relacionado con las distintas formas que puede adoptar la **psique humana**.

Sus rasgos principales son:

- 🧠 **Temática psicológica**: las mecánicas y las cartas son metáforas de emociones y estados de ánimo; el jugador no solo lanza una carta, sino que projeta una emoción.
- 🎲 **Impredecibilidad**: ni las cartas, ni el escenario, ni sus efectos son conocidos de antemano.
- ⚖️ **Igualdad**: ambos jugadores comparten el mismo sistema de cartas y las mismas probabilidades; no existen ventajas por colección o inversión.
- 🔄 **Dinamismo**: una carta aparentemente inútil puede volverse clave cuando el escenario cambia.
- 📖 **Narrativa**: la tienda permite adquirir documentos que, estilo ARG (*Alternate Reality Game*), van desvelando la historia de los personajes.

---

## 💡 Contexto: la idea

### La premisa

Cada oponente comparte un **frasco que contiene una flor donde reside su alma**. Dicha alma tiene consciencia, siente emociones y es capaz de proyectarlas en criaturas, con las que ataca o defiende frente a las criaturas del oponente. El objetivo de la partida es romper el frasco del adversario derrotando a su alma.

La flor del jugador adopta una de tres formas, que se determina mediante un **test que se realiza la primera vez que se inicia sesión**. Esa misma flor guarda relación con los tres bots contra los que se puede jugar.

### Las flores

| Flor | Características del alma | Dificultad del bot |
| :--- | :--- | :---: |
| **Afterline** | Gran corazón; responde de forma inteligente, sin odio. Más raíces buenas que malas. | Media |
| **Redline** | Se deja llevar por el pesimismo, el odio o la lujuria. Más raíces malas que buenas. | Difícil |
| **Blackline** | Gris intermedio; no ataca ni responde, se deja apuñalar con palabras. Raíces que no la nutren. | Fácil |

> En la base de datos estos valores se almacenan en el campo `Flower` de la tabla `Usuarios` como `Afterline`, `Redline` y `BlackLine`.

### Wiki y tienda

Además de la partida, PsykoDeck ofrece:

- 📖 **Una wiki** de todas las cartas y escenarios del juego. En las criaturas muestra estadísticas, nombre, tipo y un breve contexto; en los escenarios, nombre, contexto y las ventajas y desventajas que otorgan mientras están activos. La tabla de tipos incluye su justificación psicológica.
- 🛒 **Una tienda** donde conseguir documentos que narran acontecimientos relacionados con los bots y otros personajes. Estos documentos se van desbloqueando con fragmentos y puntos, dando lugar a una historia interactiva oculta tras la fachada del juego.

### Estudio de mercado

El estudio adjunto al proyecto analiza el público objetivo, las tendencias y la competencia:

- **Perfil del cliente**: personas a las que les gusta analizar el juego en profundidad, descubrir el simbolismo de cada elemento y adentrarse en experiencias inmersivas con trasfondo psicológico.
- **Tendencias actuales**: historias ocultas tras la interfaz, temas psicológicos e inteligencia emocional, dinamismo frente a formatos estáticos y el auge de los juegos *indie*.
- **Competencia**: juegos como Pokémon TCG, Hearthstone o Magic. Se comparten dinámicas básicas (construcción de mazo, criaturas, objetos, efectos, sobres) pero PsykoDeck se diferencia por su sistema de batallas impredecible, la igualdad entre jugadores y la funcionalidad dinámica de las cartas.

---

<a id="mecanicas-de-juego"></a>

## ⚙️ Mecánicas de juego

### Cartas, psique y criaturas

- La partida comienza repartiendo **4 cartas aleatorias** a cada jugador.
- En cada turno se entregan **2 cartas** más por jugador. El máximo en la mano es **6**; si está llena, las cartas nuevas se envían al saco/mazo, que se baraja en cada turno.
- El **Psique** es el recurso principal: se reciben **10 puntos de psique por turno** y es el coste necesario para invocar criaturas.
- Cada criatura tiene cuatro estadísticas:

| Estadística | Significado |
| :--- | :--- |
| **Ataque** (`Atq`) | Daño que puede provocar a una criatura o al alma enemiga. |
| **Vida** (`Vid`) | Daño que puede soportar ante una criatura enemiga. |
| **Velocidad** (`Vel`) | Cuanta más velocidad, más prioridad para atacar primero. |
| **Psique** (`Psique`) | Coste de invocación de la carta en el campo. |

- Al invocar una criatura, el jugador puede **atacar** (seleccionando la criatura enemiga), **sacrificarla** (muere al instante, recupera la mitad de su psique y obtiene una carta de habilidad según su alma) o **no hacer nada**.
- Las cartas de habilidad obtenidas por sacrificio dependen del alma: `Afterline` (Paz, Luz, Energía), `RedLine` (Dolor, Cruel, Culpa) y `BlackLine` (Vacío, Oscuridad, Errante).
- En el tablero puede haber como máximo **4 criaturas por lado** y solo se puede dañar el alma del oponente cuando este tiene **2 criaturas o menos**.

### Tipos de criaturas

Cada criatura posee un único tipo, agrupado en tres líneas:

| Línea | Tipos |
| :--- | :--- |
| **Afterline** | Paz · Luz · Energía |
| **RedLine** | Dolor · Cruel · Culpa |
| **BlackLine** | Vacío · Oscuridad · Errante |

Cada tipo tiene dos tipos contra los que golpea más fuerte y dos tipos a los que es vulnerable:

| Tipo | Golpea fuerte contra | Debilidad |
| :--- | :--- | :--- |
| Paz | Dolor · Oscuridad | Vacío · Culpa |
| Luz | Errante · Culpa | Dolor · Oscuridad |
| Energía | Vacío · Dolor | Cruel · Errante |
| Dolor | Luz · Vacío | Paz · Energía |
| Cruel | Energía · Errante | Vacío · Paz |
| Culpa | Paz · Errante | Luz · Oscuridad |
| Vacío | Cruel · Paz | Dolor · Energía |
| Oscuridad | Luz · Culpa | Paz · Dolor |
| Errante | Energía · Culpa | Luz · Cruel |

### Escenarios

Al principio de la partida y **cada 3 turnos**, el escenario cambia de forma aleatoria. Cada escenario tiene efectos propios en el combate y otorga ventajas o desventajas a determinadas criaturas, por lo que el jugador debe adaptarse constantemente a las circunstancias.

### Condición de victoria

La partida termina cuando un jugador consigue **romper el frasco del oponente**, derrotando a su alma. Para ello no debe haber criaturas que la defiendan en el tablero.

---

<a id="dimensiones-de-arte-e-interfaz"></a>

## 🎨 Dimensiones de arte e interfaz

Todas las medidas están pensadas para un `contentPane` de **1280×720 px** en Swing/WindowBuilder. El `JFrame` se ajusta con `pack()` y no es redimensionable.

### Interfaz

| Elemento | Tamaño |
| :--- | ---: |
| Área jugable (`contentPane`) | 1280 × 720 |
| `panelHud` | 1280 × 80 |
| `panelEnemigo` | 1280 × 170 |
| `panelCentro` | 1280 × 160 |
| `panelJugador` | 1280 × 170 |
| `panelMano` | 1280 × 140 |

### Cartas

| Uso | Tamaño | Origen |
| :--- | ---: | :--- |
| Máster en Krita (`.kra`) | 750 × 1050 | Dibujo completo: marco, criatura, nombre y estadísticas |
| PNG exportado | 250 × 350 | Se usa tal cual en la wiki/vista previa |
| En juego (mano/tablero) | 100 × 140 | Escalado desde el PNG con `Image.SCALE_SMOOTH` |

- Proporción: **5:7**.
- Mano llena: **6 cartas** de 100×140, separadas 20 px, centradas en `x=290`, `y=580`.
- Tablero: **4 criaturas por lado** de 100×140, `x=410`.

### Otros assets

| Asset | Máster | Export al juego |
| :--- | ---: | ---: |
| Escenario/fondo | 2560 × 1440 | 1280 × 720 |
| Flor/Alma (Afterline, Redline, BlackLine) | 1024 × 1024 | 160 × 160 |
| Iconos de tipo (9 tipos) | 256 × 256 | 32 × 32 |

> En Krita se dibuja siempre en el tamaño máster, se guarda el `.kra` y se exporta una copia PNG reducida. Para cada tamaño se parte del máster, nunca de una copia ya reducida.

---

## 📁 Estructura del repositorio

```text
ProyectoPsykoDeck/
├── src/
│   ├── informacion/                         # Documentos conceptuales del juego (PDF)
│   │   ├── Idea_CarlosChaconCazallas.pdf
│   │   └── EstudioPsykoDeck_CarlosChacon.pdf
│   └── basedatos/                           # Scripts SQL
│       ├── BasePsyko.sql                    # Estructura de la base de datos
│       └── InsertsBasePsyko.sql             # Carga de datos
├── .classpath / .project / .settings/       # Configuración del proyecto Java (Eclipse)
├── bin/                                     # Salida compilada
└── README.md                                # Este documento
```

---

<a id="base-de-datos"></a>

## 🗄️ Base de datos

### Visión general

La base de datos se llama **`BasePsyko`** y utiliza **MySQL** con juego de caracteres `utf8mb4` y collation `utf8mb4_unicode_ci`, para soportar correctamente los textos en español y los símbolos empleados en la narrativa.

El script `src/basedatos/BasePsyko.sql` contiene la definición completa: elimina la base de datos si existe, la crea, selecciona su uso y define las **9 tablas** del modelo. Cada tabla incluye comentarios descriptivos en su definición.

### Modelo entidad-relación

```mermaid
erDiagram
    Usuarios ||--o{ Objetos_Usuarios : "realiza compras"
    Objetos ||--o{ Objetos_Usuarios : "es adquirido"
    Usuarios ||--o{ Partida : "jugador 1"
    Usuarios ||--o{ Partida : "jugador 2"
    Cartas ||--o{ Criaturas : "da lugar a"
    Tipos ||--o{ Criaturas : "clasifica"
    Cartas ||--o{ Hechizos : "da lugar a"
```

### Resumen de tablas

| # | Tabla | Propósito | Clave primaria |
| :---: | :--- | :--- | :--- |
| 1 | `Usuarios` | Jugadores registrados, su flor, credenciales y fragmentos de alma. | `Id_usuario` |
| 2 | `Tipos` | Catálogo de los tipos psicológicos de las criaturas. | `Id_tipo` |
| 3 | `Cartas` | Cartas del juego, ya sean criaturas o hechizos. | `Id_carta` |
| 4 | `Criaturas` | Estadísticas y tipo de las criaturas asociadas a una carta. | `Id_criatura` |
| 5 | `Hechizos` | Efecto de las cartas de hechizo. | `Id_Hechizo` |
| 6 | `Escenarios` | Escenarios aleatorios y sus descripciones. | `Id_Escenario` |
| 7 | `Objetos` | Objetos y documentos disponibles en la tienda. | `Id_Objeto` |
| 8 | `Objetos_Usuarios` | Registro de las compras realizadas por cada usuario. | `Id_Compra` |
| 9 | `Partida` | Partidas disputadas entre dos usuarios y su estado. | `Id_Partida` |

---

### 1. Usuarios

> Tabla de los usuarios. Almacena a cada jugador registrado, el resultado de su test inicial (flor), sus credenciales y los fragmentos de alma acumulados.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_usuario` | `INT` | No | `AUTO_INCREMENT` | Identificador único del usuario. |
| `Nombre` | `VARCHAR(60)` | No | — | Nombre visible del jugador. |
| `Password_hash` | `VARCHAR(255)` | No | — | Hash de la contraseña del usuario. |
| `Email` | `VARCHAR(100)` | No | — | Correo electrónico del usuario. |
| `Flower` | `ENUM('Afterline','Redline','BlackLine')` | Sí | — | Flor asignada al alma del jugador. |
| `Fragment_soul` | `INT UNSIGNED` | No | `0` | Fragmentos de alma acumulados por el usuario. |

- **Clave primaria:** `PK_Usuario` (`Id_usuario`).
- **Relaciones:** un usuario puede aparecer en varias compras (`Objetos_Usuarios`) y en varias partidas (`Partida`, como jugador 1 o jugador 2).

---

### 2. Tipos

> Tabla de los tipos. Catálogo de los tipos psicológicos que puede tener una criatura (Paz, Luz, Energía, Dolor, Cruel, Culpa, Vacío, Oscuridad y Errante), agrupados en las líneas Afterline, RedLine y BlackLine.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_tipo` | `INT` | No | `AUTO_INCREMENT` | Identificador único del tipo. |
| `Nombre` | `VARCHAR(20)` | No | — | Nombre del tipo psicológico. |

- **Clave primaria:** `PK_Tipo` (`Id_tipo`).
- **Relaciones:** un tipo puede clasificar a varias criaturas (`Criaturas`).

---

### 3. Cartas

> Tabla de las cartas. Representa cualquier carta del juego, diferenciando entre criaturas y hechizos, e incluye los datos visuales y el coste de psique.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_carta` | `INT` | No | `AUTO_INCREMENT` | Identificador único de la carta. |
| `Tipo_carta` | `ENUM('CRIATURA','HECHIZO')` | No | — | Naturaleza de la carta. |
| `Urlimg` | `VARCHAR(2000)` | No | — | URL de la ilustración de la carta. |
| `Nombre` | `VARCHAR(60)` | No | — | Nombre de la carta. |
| `Psique` | `INT` | No | — | Coste de psique necesario para jugar la carta. |

- **Clave primaria:** `PK_Carta` (`Id_carta`).
- **Relaciones:** una carta puede asociarse a una criatura (`Criaturas`) o a un hechizo (`Hechizos`).

---

### 4. Criaturas

> Tabla de las criaturas. Completa una carta de tipo `CRIATURA` con sus estadísticas de combate y su tipo psicológico.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_criatura` | `INT` | No | `AUTO_INCREMENT` | Identificador de la criatura. |
| `Atq` | `INT` | No | — | Ataque de la criatura: daño que puede provocar. |
| `Vid` | `INT` | No | — | Vida de la criatura: daño que puede soportar. |
| `Vel` | `INT` | No | — | Velocidad de la criatura: prioridad al atacar. |
| `Id_tipo` | `INT` | No | — | Identificador de su tipo (`Tipos`). |
| `Id_carta` | `INT` | Sí | — | Identificador de la carta asociada (`Cartas`). |

- **Clave primaria:** `PK_Criatura` (`Id_criatura`).
- **Claves foráneas:**
  - `FK_Criatura_Carta` (`Id_carta`) → `Cartas(Id_carta)`.
  - `FK_Criatura_Tipo` (`Id_tipo`) → `Tipos(Id_tipo)`.
- **Relaciones:** cada criatura pertenece a un tipo y se vincula a su carta, de la que toma nombre, imagen y coste de psique.

---

### 5. Hechizos

> Tabla de los hechizos. Completa una carta de tipo `HECHIZO` con el efecto que produce al ser jugada.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_Hechizo` | `INT` | No | `AUTO_INCREMENT` | Identificador del hechizo. |
| `Efecto` | `VARCHAR(60)` | No | — | Descripción del efecto de la carta. |
| `Id_carta` | `INT` | Sí | — | Identificador de la carta asociada (`Cartas`). |

- **Clave primaria:** `PK_Hechizo` (`Id_Hechizo`).
- **Clave foránea:** `FK_Hechizo_Carta` (`Id_carta`) → `Cartas(Id_carta)`.
- **Relaciones:** cada hechizo se vincula a una carta, de la que toma nombre, imagen y coste de psique.

---

### 6. Escenarios

> Tabla de los escenarios. Describe los escenarios que aparecen al inicio de la partida y cada tres turnos, con las ventajas y desventajas que aplican sobre las criaturas.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_Escenario` | `INT` | No | `AUTO_INCREMENT` | Identificador del escenario. |
| `Nombre` | `VARCHAR(50)` | No | — | Nombre del escenario. |
| `Descripcion` | `VARCHAR(500)` | No | — | Descripción del escenario y de sus efectos. |

- **Clave primaria:** `PK_Escenario` (`Id_Escenario`).

---

### 7. Objetos

> Tabla de los objetos. Catálogo de la tienda: documentos narrativos y demás objetos que el jugador puede adquirir para avanzar en la historia del juego.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_Objeto` | `INT` | No | `AUTO_INCREMENT` | Identificador del objeto. |
| `Nombre` | `VARCHAR(50)` | No | — | Nombre del objeto. |
| `Descripcion` | `VARCHAR(120)` | No | — | Descripción del objeto. |
| `Coste` | `INT` | No | — | Coste del objeto en la tienda. |

- **Clave primaria:** `Pk_Id_Objetos` (`Id_Objeto`).
- **Relaciones:** un objeto puede aparecer en varias compras (`Objetos_Usuarios`).

---

### 8. Objetos_Usuarios

> Tabla de las compras de cada usuario. Tabla de unión que registra qué objeto ha adquirido cada jugador.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_Compra` | `INT` | No | `AUTO_INCREMENT` | Identificador de la compra. |
| `Id_Usuario` | `INT` | Sí | — | Identificador del usuario que realiza la compra (`Usuarios`). |
| `Id_Objeto` | `INT` | Sí | — | Identificador del objeto comprado (`Objetos`). |

- **Clave primaria:** `PK_Id_Compra` (`Id_Compra`).
- **Claves foráneas:**
  - `FK_Id_Usuario` (`Id_Usuario`) → `Usuarios(Id_usuario)`.
  - `FK_Id_Objeto` (`Id_Objeto`) → `Objetos(Id_Objeto)`.
- **Relaciones:** relaciona un usuario con un objeto, formando el historial de adquisiciones de la tienda.

---

### 9. Partida

> Tabla de las partidas. Registra cada enfrentamiento entre dos usuarios y el estado en el que se encuentra.

| Columna | Tipo | Nulo | Por defecto | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| `Id_Partida` | `INT` | No | `AUTO_INCREMENT` | Identificador de la partida. |
| `Id_User1` | `INT` | Sí | — | Identificador del primer jugador (`Usuarios`). |
| `Id_User2` | `INT` | Sí | — | Identificador del segundo jugador (`Usuarios`). |
| `Estado` | `VARCHAR(30)` | Sí | — | Estado actual de la partida. |

- **Clave primaria:** `PK_Id_Partida` (`Id_Partida`).
- **Claves foráneas:**
  - `FK_Id_Player1` (`Id_User1`) → `Usuarios(Id_usuario)`.
  - `FK_Id_Player2` (`Id_User2`) → `Usuarios(Id_usuario)`.
- **Relaciones:** cada partida enfrenta a dos usuarios, que pueden participar en tantas partidas como se registren.

---

### Resumen de relaciones

| Tabla origen | Columna | Tabla referida | Restricción | Significado |
| :--- | :--- | :--- | :--- | :--- |
| `Criaturas` | `Id_carta` | `Cartas(Id_carta)` | `FK_Criatura_Carta` | La criatura toma nombre, imagen y psique de su carta. |
| `Criaturas` | `Id_tipo` | `Tipos(Id_tipo)` | `FK_Criatura_Tipo` | La criatura pertenece a un tipo psicológico. |
| `Hechizos` | `Id_carta` | `Cartas(Id_carta)` | `FK_Hechizo_Carta` | El hechizo toma nombre, imagen y psique de su carta. |
| `Objetos_Usuarios` | `Id_Usuario` | `Usuarios(Id_usuario)` | `FK_Id_Usuario` | Compra realizada por un usuario. |
| `Objetos_Usuarios` | `Id_Objeto` | `Objetos(Id_Objeto)` | `FK_Id_Objeto` | Objeto adquirido en la compra. |
| `Partida` | `Id_User1` | `Usuarios(Id_usuario)` | `FK_Id_Player1` | Primer jugador de la partida. |
| `Partida` | `Id_User2` | `Usuarios(Id_usuario)` | `FK_Id_Player2` | Segundo jugador de la partida. |

---

## 🚀 Puesta en marcha de la base de datos

El script `src/basedatos/BasePsyko.sql` puede ejecutarse desde la línea de comandos de MySQL:

```bash
mysql -u <usuario> -p < src/basedatos/BasePsyko.sql
```

También puede abrirse directamente en una herramienta como MySQL Workbench y ejecutarse por completo. El script recrea la base de datos `BasePsyko` y deja las nueve tablas listas para recibir datos. El archivo `src/basedatos/InsertsBasePsyko.sql` está preparado para la carga de registros.

---

## 📚 Documentación de referencia

| Archivo | Contenido |
| :--- | :--- |
| [`src/informacion/Idea_CarlosChaconCazallas.pdf`](src/informacion/Idea_CarlosChaconCazallas.pdf) | Idea original del juego: premisa, flores, criaturas, tipos, reglas de partida, escenarios, wiki y tienda. |
| [`src/informacion/EstudioPsykoDeck_CarlosChacon.pdf`](src/informacion/EstudioPsykoDeck_CarlosChacon.pdf) | Estudio de mercado: cliente objetivo, tendencias, competencia y diferenciadores de PsykoDeck. |
| [`src/basedatos/BasePsyko.sql`](src/basedatos/BasePsyko.sql) | Definición de la base de datos `BasePsyko` y sus nueve tablas. |

---

<div align="center">

🃏 **PsykoDeck** · *Proyecto de Trabajo de Fin de Grado* · Carlos Chacón Cazallas

</div>
