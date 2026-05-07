-- --------------------------------------------------------
-- SCRIPT DE CARGA DE DATOS - ESTACIONES ARGENTINA
-- --------------------------------------------------------

USE `estaciones`;

-- 1. CARGA DE UNIDADES
INSERT INTO `unidad` (`nombre`) VALUES 
('Celsius'),
('Hectopascales'),
('Porcentaje'),
('Kilómetros por hora');

-- 2. CARGA DE UBICACIÓN GEOGRÁFICA
INSERT INTO `pais` (`nombre`) VALUES ('Argentina');

-- Provincia de Buenos Aires (ID 1) y Córdoba (ID 2)
INSERT INTO `provincia` (`nombre`, `provincia_id`) VALUES 
('Buenos Aires', 1),
('Córdoba', 1);

-- Localidades
INSERT INTO `localidad` (`nombre`, `provincia_id`) VALUES 
('Bahía Blanca', 1),
('La Plata', 1),
('Villa Carlos Paz', 2),
('Río Cuarto', 2);

-- 3. CARGA DE SENSORES
-- Nota: Dejamos unidad_id como NULL inicialmente si la FK da problemas por la circularidad, 
-- pero siguiendo tu script, estos son los sensores básicos:
INSERT INTO `sensor` (`nombre`, `unidad_id`) VALUES 
('Termómetro', NULL),
('Barómetro', NULL),
('Higrómetro', NULL),
('Anemómetro', NULL);

-- 4. CARGA DE ESTACIONES
INSERT INTO `estaciones` (`nombre`, `latitud`, `longitud`, `localidad_id`) VALUES 
('Estación Costanera', -38.718300, -62.266300, 1),
('Estación Centro', -34.921400, -57.954500, 2),
('Estación Observatorio', -31.416700, -64.183300, 3),
('Estación Campus UNRC', -33.123500, -64.348900, 4);

-- 5. VINCULACIÓN ESTACIÓN-SENSOR (Tabla intermedia)
INSERT INTO `estacion_sensor` (`estacion_id`, `sensor_id`) VALUES 
(1, 1), -- Bahía Blanca tiene Termómetro
(1, 4), -- Bahía Blanca tiene Anemómetro
(3, 1), -- Carlos Paz tiene Termómetro
(3, 3); -- Carlos Paz tiene Higrómetro

-- 6. MEDICIONES DE EJEMPLO
-- Usamos fechas y valores decimales según tu estructura
INSERT INTO `medicion` (`id`, `estacion_sensor`, `valor`, `fecha`, `hora`) VALUES 
(1, 1, 24.500000, CURDATE(), CURDATE()),
(2, 2, 12.000000, CURDATE(), CURDATE()),
(3, 3, 19.800000, CURDATE(), CURDATE()),
(4, 4, 65.000000, CURDATE(), CURDATE());
USE `estaciones`;
-- Esto vincula los sensores con las unidades para que el JOIN funcione
UPDATE sensor SET unidad_id = 1 WHERE nombre = 'Termómetro';
UPDATE sensor SET unidad_id = 2 WHERE nombre = 'Barómetro';
UPDATE sensor SET unidad_id = 3 WHERE nombre = 'Higrómetro';
UPDATE sensor SET unidad_id = 4 WHERE nombre = 'Anemómetro';
USE `estaciones`;

-- Nuevas Provincias
INSERT INTO `provincia` (`nombre`, `provincia_id`) VALUES 
('Mendoza', 1), ('Salta', 1), ('Chubut', 1);

-- Nuevas Localidades
INSERT INTO `localidad` (`nombre`, `provincia_id`) VALUES 
('San Rafael', 3), ('Cafayate', 4), ('Puerto Madryn', 5);

-- Nuevas Estaciones
INSERT INTO `estaciones` (`nombre`, `latitud`, `longitud`, `localidad_id`) VALUES 
('Estación Viñedos', -34.6177, -68.3301, 5),
('Estación Valles Calchaquíes', -26.0697, -65.9760, 6),
('Estación Golfo Nuevo', -42.7692, -65.0385, 7);

-- Vincular Sensores a las nuevas estaciones
INSERT INTO `estacion_sensor` (`estacion_id`, `sensor_id`) VALUES 
(5, 1), (5, 3), -- Mendoza: Temp e Humedad
(6, 1), (6, 2), -- Salta: Temp y Presión
(7, 1), (7, 4); -- Chubut: Temp y Viento

-- Generar mediciones variadas
INSERT INTO `medicion` (`estacion_sensor`, `valor`, `fecha`, `hora`) VALUES 
(5, 28.5, CURDATE(), CURTIME()), -- Calor en Mendoza
(6, 1013.2, CURDATE(), CURTIME()), -- Presión en Salta
(7, 45.0, CURDATE(), CURTIME()); -- Mucho viento en Madryn
USE `estaciones`;

-- Insertar más estaciones para tener de dónde elegir
INSERT INTO `estaciones` (`nombre`, `latitud`, `longitud`, `localidad_id`) VALUES 
('Base Marambio', -64.2410, -56.6262, 7),
('Portal de los Andes', -24.2120, -66.3180, 6),
('Puerto Iguazú', -25.5991, -54.5736, 1);

-- Vincular sensores
INSERT INTO `estacion_sensor` (`estacion_id`, `sensor_id`) VALUES 
(8, 1), (9, 1), (10, 1); -- Todos con Termómetro para comparar temperaturas

-- Mediciones con climas extremos
INSERT INTO `medicion` (`estacion_sensor`, `valor`, `fecha`, `hora`) VALUES 
(8, -5.2, CURDATE(), CURTIME()),  -- Marambio (Frío)
(9, 15.0, CURDATE(), CURTIME()),  -- Salta (Templado)
(10, 32.4, CURDATE(), CURTIME()); -- Iguazú (Calor)