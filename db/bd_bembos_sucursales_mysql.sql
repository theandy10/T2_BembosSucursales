/* ============================================================
   T2 - Lenguaje de Programacion I
   Base de datos : BD_BembosSucursales
   Motor         : MySQL 8.x (MySQL Workbench)
   Caso          : Gestion de sucursales de Bembos a nivel nacional

   Ejecutar este script con un usuario administrador (root).
   Crea la base de datos, la tabla, los datos de ejemplo y el
   usuario de aplicacion usr_bembos / Bembos2026*.
   ============================================================ */

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS BD_BembosSucursales
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE BD_BembosSucursales;

/* Usuario de la aplicacion web */
CREATE USER IF NOT EXISTS 'usr_bembos'@'%' IDENTIFIED BY 'Bembos2026*';
GRANT SELECT, INSERT, UPDATE, DELETE ON BD_BembosSucursales.* TO 'usr_bembos'@'%';
FLUSH PRIVILEGES;

CREATE TABLE IF NOT EXISTS sucursales (
    id_sucursal    INT          NOT NULL AUTO_INCREMENT,
    nombre         VARCHAR(80)  NOT NULL,
    region         VARCHAR(60)  NOT NULL,
    provincia      VARCHAR(60)  NOT NULL,
    distrito       VARCHAR(60)  NOT NULL,
    direccion      VARCHAR(150) NOT NULL,
    fecha_registro DATE         NOT NULL DEFAULT (CURRENT_DATE),
    gerente        VARCHAR(80)  NOT NULL,
    dni_gerente    CHAR(8)      NOT NULL,
    estado         TINYINT(1)   NOT NULL DEFAULT 1,
    PRIMARY KEY (id_sucursal),
    CONSTRAINT ck_sucursales_dni CHECK (dni_gerente REGEXP '^[0-9]{8}$')
) ENGINE = InnoDB;

INSERT INTO sucursales
    (nombre, region, provincia, distrito, direccion, fecha_registro, gerente, dni_gerente, estado)
VALUES
    ('Bembos Miraflores',       'Lima',        'Lima',     'Miraflores', 'Av. Larco 345',                  '2026-01-12', 'Carla Mendoza Rios',     '45872136', 1),
    ('Bembos Arequipa Centro',  'Arequipa',    'Arequipa', 'Arequipa',   'Calle Mercaderes 118',           '2026-02-03', 'Jorge Salas Portugal',   '29451873', 1),
    ('Bembos Trujillo Real',    'La Libertad', 'Trujillo', 'Trujillo',   'Av. Mansiche 300, Real Plaza',   '2026-02-18', 'Maria Fernandez Diaz',   '70124589', 1),
    ('Bembos Cusco Plaza',      'Cusco',       'Cusco',    'Cusco',      'Plaza de Armas 102',             '2026-03-05', 'Luis Quispe Huaman',     '41238965', 1),
    ('Bembos Piura Open Plaza', 'Piura',       'Piura',    'Piura',      'Av. Andres Avelino Caceres 147', '2026-03-21', 'Ana Castillo Seminario', '63587412', 0);

SELECT id_sucursal, nombre, region, provincia, distrito, gerente, dni_gerente, estado, fecha_registro
FROM sucursales
ORDER BY id_sucursal;
