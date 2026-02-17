--Actividad Evalución Final Modulo 5

DROP TABLE IF EXISTS reparto_soltera_otra_vez;
CREATE TABLE reparto_soltera_otra_vez
(
    nombre character varying(255) NOT NULL,
    temporadas integer,
    protagonico boolean,
    sueldo integer,
    PRIMARY KEY (nombre)
);

insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Paz Bascunan', 3, true, 100);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Pablo Macaya', 3, true, 100);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Cristian Arriagada', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Josefina Montane', 2, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Loreto Aravena', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Lorena Bosch', 2, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Nicolas Poblete', 2, true, 85);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Hector Morales', 3, true, 80);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Aranzaza Yankovic', 2, true, 80);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Luis Gnecco', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Catalina Guerra', 3, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Solange Lackington', 2, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Ignacio Garmendia', 2, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Julio Gonzalez', 3, true, 75);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Antonella Orsini', 3, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Tamara Acosta', 1, false, 60);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Silvia Santelices', 1, false, 55);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Alejandro Trejo', 1, false, 55);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Grimanesa Jimenez', 1, false, 60);

DROP TABLE IF EXISTS reparto_papi_ricky;
CREATE TABLE reparto_papi_ricky
(
    nombre character varying(255) NOT NULL,
    capitulos integer,
    protagonico boolean,
    sueldo integer,
    PRIMARY KEY (nombre)
);

insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Jorge Zabaleta', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Belen Soto', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Tamara Acosta', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Maria Elena Swett', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Juan Falcon', 135, true, 95);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Silvia Santelices', 135, true, 85);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Leonardo Perucci', 135, true, 85);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Teresita Reyes', 135, true, 80);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Luis Gnecco', 135, true, 75);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Alejandro Trejo', 135, true, 65);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Grimanesa Jimenez', 135, true, 60);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Remigio Remedy', 135, true, 60);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Maria Paz Grandjean', 135, true, 55);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Hector Morales', 135, true, 50);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Cesar Caillet', 135, true, 40);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Jose Tomas Guzman', 135, true, 25);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Manuel Aguirre', 135, true, 30);

--  1. Crear una consulta para obtener todos los actores que participaron en ambas teleseries, el 
-- sueldo que obtuvieron en cada una y la suma de ambos sueldos, todo esto ordenado por el
-- nombre del actor.
SELECT 
    rs.nombre,
    rs.sueldo AS sueldo_soltera_otra_vez,
    rp.sueldo AS sueldo_papi_ricky,
    (rs.sueldo + rp.sueldo) AS suma_sueldos
FROM 
    reparto_soltera_otra_vez rs
INNER JOIN 
    reparto_papi_ricky rp ON rs.nombre = rp.nombre
ORDER BY 
    rs.nombre;

-- 2. Crear una consulta para obtener todos los actores que participaron exclusivamente en
-- soltera otra vez, con un sueldo mayor a 90.
SELECT 
    rs.nombre,
    rs.temporadas,
    rs.protagonico,
    rs.sueldo
FROM 
    reparto_soltera_otra_vez rs
LEFT JOIN 
    reparto_papi_ricky rp ON rs.nombre = rp.nombre
WHERE 
    rp.nombre IS NULL
    AND rs.sueldo > 90
ORDER BY 
    rs.nombre;

-- 3. Crear una consulta para obtener solo los actores con sueldo inferior a 85 que actuaron en
--  cualquiera de las dos teleseries, pero no en las dos.
SELECT 
    nombre,
    'Soltera Otra Vez' AS teleserie,
    sueldo
FROM 
    reparto_soltera_otra_vez
WHERE 
    sueldo < 85
    AND nombre NOT IN (
        SELECT nombre 
        FROM reparto_papi_ricky
    )

UNION

SELECT 
    nombre,
    'Papi Ricky' AS teleserie,
    sueldo
FROM 
    reparto_papi_ricky
WHERE 
    sueldo < 85
    AND nombre NOT IN (
        SELECT nombre 
        FROM reparto_soltera_otra_vez
    )
ORDER BY 
    nombre;

--CREAR MODELO ENTIDAD RELACIÓN:

--Considere el siguiente diagrama sin terminar:
        Actores				reparto_actores		    teleseries
---RELACIÓN: Muchos a Muchos (M:N)
-- Un actor puede participar en varias teleseries
--Una teleserie puede tener varios actores
--reparto_actores es la tabla intermedia que resuelve la relación M:N


--1.	Terminar diagrama ER, se adjunta archivo .drawio


--2. Crear los scripts de creación de tablas, campos y llaves necesarias. Para poblar las tablas, 
--incluya inserts de los mismos datos del ejercicio anterior adaptados a este nuevo sistema mejorado. 


--Tabla actores:
CREATE TABLE actores (
    id_actor SERIAL PRIMARY KEY NOT NULL,
    nombre character varying(255) NOT NULL
);

insert into actores (nombre) values ('Pablo Macaya'),
insert into actores (nombre) values ('Paz Bascunan'),
insert into actores (nombre) values ('Cristian Arriagada'),
insert into actores (nombre) values ('Josefina Montane'),
insert into actores (nombre) values ('Loreto Aravena'),
insert into actores (nombre) values ('Lorena Bosch'),
insert into actores (nombre) values ('Nicolas Poblete'),
insert into actores (nombre) values ('Aranzaza Yankovic'),
insert into actores (nombre) values ('Luis Gnecco'),
insert into actores (nombre) values ('Catalina Guerra'),
insert into actores (nombre) values ('Solange Lackington'),
insert into actores (nombre) values ('Ignacio Garmendia'),
insert into actores (nombre) values ('Julio Gonzalez'),
insert into actores (nombre) values ('Antonella Orsini'),
insert into actores (nombre) values ('Tamara Acosta'),
insert into actores (nombre) values ('Silvia Santelices'),
insert into actores (nombre) values ('Alejandro Trejo'),
insert into actores (nombre) values ('Grimanesa Jimenez'),
insert into actores (nombre) values ('Jorge Zabaleta'),
insert into actores (nombre) values ('Belen Soto'),
insert into actores (nombre) values ('Maria Elena Swett'),
insert into actores (nombre) values ('Juan Falcon'),
insert into actores (nombre) values ('Leonardo Perucci'),
insert into actores (nombre) values ('Teresita Reyes'),
insert into actores (nombre) values ('Remigio Remedy'),
insert into actores (nombre) values ('Maria Paz Grandjean'),
insert into actores (nombre) values ('Hector Morales'),
insert into actores (nombre) values ('Cesar Caillet'),
insert into actores (nombre) values ('Jose Tomas Guzman'),
insert into actores (nombre) values ('Manuel Aguirre');


--Tabla teleseries
CREATE TABLE teleseries (
    id_teleserie SERIAL PRIMARY KEY NOT NULL,
    nombre_teleserie character varying(255) NOT NULL
);

insert into teleseries (nombre_teleserie) values ('soltera_otra_vez'),
insert into teleseries (nombre_teleserie) values ('papi_ricky');


--Tabla reparto_actores:
CREATE TABLE reparto_actores (
    id_reparto SERIAL PRIMARY KEY NOT NULL,
    id_actor INTEGER NOT NULL,
    id_teleserie INTEGER NOT NULL,
    protagonico BOOLEAN,
    FOREIGN KEY (id_actor) REFERENCES actores(id_actor),
    FOREIGN KEY (id_teleserie) REFERENCES teleseries(id_teleserie)
    ON DELETE CASCADE
);

insert into reparto_actores (id_actor, id_teleserie, protagonico) values 
(1, 1, true),
(2, 1, true),
(3, 1, true),
(4, 1, true),
(5, 1, true),
(6, 1, true),
(7, 1, true),
(8, 1, true),
(9, 1, true),
(10, 1, true),
(11, 1, true),
(12, 1, true),
(13, 1, true),
(14, 1, true),
(15, 1, false),
(16, 1, false),
(17, 1, false),
(18, 1, false),
(19, 2, true),
(20, 2, true),
(21, 2, true),
(22, 2, true),
(23, 2, true),
(24, 2, true),
(25, 2, true),
(26, 2, true),
(27, 2, true),
(28, 2, true),
(29, 2, true),
(30, 2, true);


-- Índices para mejorar rendimiento en consultas
CREATE INDEX idx_reparto_actor ON reparto_actores(id_actor);
CREATE INDEX idx_reparto_teleserie ON reparto_actores(id_teleserie);
CREATE INDEX idx_reparto_protagonico ON reparto_actores(protagonico);

--3. Crear una consulta que muestre todas las teleseries y todos los actores de reparto asociados. 
-- No incluya los actores de rol secundario.

SELECT 
    t.nombre_teleserie,
    a.nombre AS nombre_actor
FROM teleseries t
JOIN reparto_actores ra ON t.id_teleserie = ra.id_teleserie
JOIN actores a ON ra.id_actor = a.id_actor
WHERE ra.protagonico = true;




