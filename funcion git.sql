CREATE DATABASE parcial_funciones;
USE parcial_funciones;

CREATE TABLE productos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    categoria_id INT
);
INSERT INTO productos(nombre, precio, categoria_id) VALUES
-- CATEGORIA 1 (Tecnología)
('Prod1', 3000, 1), ('Prod2', 2500, 1), ('Prod3', 2000, 1),
('Prod4', 1500, 1), ('Prod5', 1200, 1), ('Prod6', 800, 1),
('Prod7', 600, 1), ('Prod8', 400, 1), ('Prod9', 200, 1), ('Prod10', 100, 1),
('Prod11', 3100, 1), ('Prod12', 2700, 1), ('Prod13', 2300, 1),
('Prod14', 1800, 1), ('Prod15', 900, 1), ('Prod16', 700, 1),
('Prod17', 500, 1), ('Prod18', 300, 1), ('Prod19', 150, 1), ('Prod20', 50, 1),

-- CATEGORIA 2 (Hogar)
('Prod21', 1000, 2), ('Prod22', 900, 2), ('Prod23', 800, 2),
('Prod24', 700, 2), ('Prod25', 600, 2), ('Prod26', 500, 2),
('Prod27', 400, 2), ('Prod28', 300, 2), ('Prod29', 200, 2), ('Prod30', 100, 2),
('Prod31', 1100, 2), ('Prod32', 950, 2), ('Prod33', 850, 2),
('Prod34', 750, 2), ('Prod35', 650, 2), ('Prod36', 550, 2),
('Prod37', 450, 2), ('Prod38', 350, 2), ('Prod39', 250, 2), ('Prod40', 150, 2),

-- CATEGORIA 3 (Oficina)
('Prod41', 600, 3), ('Prod42', 550, 3), ('Prod43', 500, 3),
('Prod44', 450, 3), ('Prod45', 400, 3), ('Prod46', 350, 3),
('Prod47', 300, 3), ('Prod48', 250, 3), ('Prod49', 200, 3), ('Prod50', 150, 3),
('Prod51', 650, 3), ('Prod52', 580, 3), ('Prod53', 520, 3),
('Prod54', 480, 3), ('Prod55', 420, 3), ('Prod56', 360, 3),
('Prod57', 310, 3), ('Prod58', 260, 3), ('Prod59', 210, 3), ('Prod60', 160, 3),

-- CATEGORIA 4 (Premium)
('Prod61', 5000, 4), ('Prod62', 4800, 4), ('Prod63', 4500, 4),
('Prod64', 4200, 4), ('Prod65', 3900, 4), ('Prod66', 3500, 4),
('Prod67', 3000, 4), ('Prod68', 2500, 4), ('Prod69', 2000, 4), ('Prod70', 1500, 4),
('Prod71', 5100, 4), ('Prod72', 4700, 4), ('Prod73', 4400, 4),
('Prod74', 4100, 4), ('Prod75', 3800, 4), ('Prod76', 3400, 4),
('Prod77', 2900, 4), ('Prod78', 2400, 4), ('Prod79', 1900, 4), ('Prod80', 1400, 4),

-- EXTRA 
('Prod81', 3050, 1), ('Prod82', 920, 2), ('Prod83', 610, 3), ('Prod84', 5050, 4),
('Prod85', 2800, 1), ('Prod86', 870, 2), ('Prod87', 330, 3), ('Prod88', 4700, 4),
('Prod89', 1500, 1), ('Prod90', 720, 2), ('Prod91', 290, 3), ('Prod92', 3600, 4),
('Prod93', 1100, 1), ('Prod94', 540, 2), ('Prod95', 210, 3), ('Prod96', 3100, 4),
('Prod97', 800, 1), ('Prod98', 430, 2), ('Prod99', 180, 3), ('Prod100', 2600, 4);

DROP FUNCTION evaluar_producto;
DELIMITER //
CREATE FUNCTION evaluar_producto(precio DECIMAL(10,2),promedio DECIMAL (10,2),max_categoria DECIMAL(10,2))
RETURNS VARCHAR(20)
DETERMINISTIC

BEGIN
    
    RETURN CASE
    
    WHEN precio = max_categoria THEN 'ELITE'
    WHEN precio > promedio THEN 'ALTO'
    WHEN precio = promedio THEN 'PROMEDIO'
    ELSE 'BAJO'
    
    END ;
	
END //

DELIMITER ;

-- consulta final
SELECT 
    p1.nombre,
    p1.precio,
    p1.categoria_id,
    
    (SELECT AVG(p2.precio) 
     FROM productos p2 
     WHERE p2.categoria_id = p1.categoria_id) AS promedio_categoria,

    (SELECT MAX(p2.precio) 
     FROM productos p2 
     WHERE p2.categoria_id = p1.categoria_id) AS maximo_categoria,

    evaluar_producto(
        p1.precio,
        (SELECT AVG(p2.precio) 
         FROM productos p2 
         WHERE p2.categoria_id = p1.categoria_id),
        (SELECT MAX(p2.precio) 
         FROM productos p2 
         WHERE p2.categoria_id = p1.categoria_id)
    ) AS clasificacion

FROM productos p1;

