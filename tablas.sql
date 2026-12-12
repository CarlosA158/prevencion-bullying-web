-- Tablas del proyecto Pagina para Prevenir el Bullying (CBTIS No 49)
-- Se importa desde phpMyAdmin dentro de la base de datos ya creada
--
-- En local (XAMPP) primero crea la base cbtis_web y selecciónala
-- En InfinityFree la base la crea el panel y trae su propio nombre (if0_XXXX_cbtis_web)
-- por eso aqui no se usa CREATE DATABASE

-- Tabla mensajes (contacto.php y mensajes.php)
CREATE TABLE IF NOT EXISTS mensajes (
    id      INT NOT NULL AUTO_INCREMENT,
    mensaje VARCHAR(500) NOT NULL,
    fecha   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla encuestas (encuesta.php)
CREATE TABLE IF NOT EXISTS encuestas (
    id         INT NOT NULL AUTO_INCREMENT,
    grado      VARCHAR(20)  NOT NULL,
    visto      VARCHAR(10)  NOT NULL,
    tipos      VARCHAR(100) NULL,
    avisar     VARCHAR(10)  NOT NULL,
    seguridad  TINYINT      NOT NULL,
    comentario VARCHAR(500) NOT NULL,
    fecha      TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla compromisos (compromiso.php)
CREATE TABLE IF NOT EXISTS compromisos (
    id         INT NOT NULL AUTO_INCREMENT,
    nombre     VARCHAR(30) NULL,
    compromiso VARCHAR(30) NOT NULL,
    fecha      TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
