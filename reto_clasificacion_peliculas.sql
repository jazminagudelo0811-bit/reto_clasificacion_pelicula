
-- 1. Creación de la base de datos y selección
CREATE DATABASE IF NOT EXISTS clasificacion_peliculas
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE clasificacion_peliculas;

-- 2. Creación de la tabla peliculas
DROP TABLE IF EXISTS peliculas;
CREATE TABLE peliculas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    edad_recomendada INT NOT NULL
);
-- 3. Inserción de registros de prueba con títulos reales
INSERT INTO peliculas (titulo, edad_recomendada) VALUES
    ('Toy Story', 0),
    ('El Rey León', 7),
    ('Spider-Man: Un nuevo universo', 10),
    ('Harry Potter y el cáliz de fuego', 13),
    ('Los Juegos del Hambre', 14),
    ('El Caballero de la Noche', 16),
    ('Deadpool', 18),
    ('Oppenheimer', 18),
    ('El Padrino', 21);

-- 4. Creación de la función definida por el usuario (UDF): clasificar_pelicula
DROP FUNCTION IF EXISTS clasificar_pelicula;

DELIMITER //
CREATE FUNCTION clasificar_pelicula(edad INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE categoria VARCHAR(20);
    IF edad < 13 THEN
        SET categoria = 'Para niños';
    ELSEIF edad >= 13 AND edad < 18 THEN
        SET categoria = 'Para adolescentes';
    ELSE
        SET categoria = 'Para adultos';
    END IF;
    RETURN categoria;
END //

DELIMITER ;
-- 5. Consulta SELECT aplicando la función y ordenando alfabéticamente
SELECT 
    titulo,
    clasificar_pelicula(edad_recomendada) AS clasificacion
FROM peliculas
ORDER BY titulo ASC;