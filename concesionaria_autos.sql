SELECT * FROM concesionaria_autos.vehiculo;
ALTER TABLE concesionaria_autos.venta_detalle
ADD CONSTRAINT fk_detalle_vehiculo
FOREIGN KEY (id_vehiculo)
REFERENCES concesionaria_autos.vehiculo(id_vehiculo)
ON DELETE NO ACTION
ON UPDATE CASCADE;   

SHOW CREATE TABLE concesionaria_autos.venta_detalle;

SELECT SUM(vd.precio_venta) AS total_generado
FROM concesionaria_autos.venta_detalle vd;

CREATE OR REPLACE VIEW concesionaria_autos.v_total_generado AS
SELECT SUM(vd.precio_venta) AS total_generado
FROM concesionaria_autos.venta_detalle vd;

SELECT * FROM concesionaria_autos.v_total_generado;

SELECT SUM(vd.precio_venta) AS total_generado
FROM concesionaria_autos.venta_detalle vd;

SELECT 
  v.id_vendedor,
  ven.nombre,
  ven.apellido,
  SUM(vd.precio_venta) AS total_vendido,
  COUNT(DISTINCT v.id_venta) AS cantidad_ventas
FROM concesionaria_autos.venta_detalle vd
JOIN concesionaria_autos.venta v 
  ON v.id_venta = vd.id_venta
JOIN concesionaria_autos.vendedores ven
  ON ven.id_vendedor = v.id_vendedor
GROUP BY v.id_vendedor, ven.nombre, ven.apellido
ORDER BY total_vendido DESC;

DESCRIBE concesionaria_autos.vendedores;

SELECT
  v.id_vendedor,
  ven.nombre,
  ven.apellido,
  SUM(vd.precio_venta) AS total_vendido,
  COUNT(DISTINCT v.id_venta) AS cantidad_ventas
FROM concesionaria_autos.venta_detalle vd
JOIN concesionaria_autos.venta v 
  ON v.id_venta = vd.id_venta
JOIN concesionaria_autos.vendedores ven
  ON ven.idvendedores = v.id_vendedor
GROUP BY v.id_vendedor, ven.nombre, ven.apellido
ORDER BY total_vendido DESC;

CREATE OR REPLACE VIEW concesionaria_autos.v_vendedores_exitosos AS
SELECT
  v.id_vendedor,
  ven.nombre,
  ven.apellido,
  SUM(vd.precio_venta) AS total_vendido,
  COUNT(DISTINCT v.id_venta) AS cantidad_ventas
FROM concesionaria_autos.venta_detalle vd
JOIN concesionaria_autos.venta v 
  ON v.id_venta = vd.id_venta
JOIN concesionaria_autos.vendedores ven
  ON ven.idvendedores = v.id_vendedor
GROUP BY v.id_vendedor, ven.nombre, ven.apellido;

SELECT * FROM concesionaria_autos.v_vendedores_exitosos;

SELECT * FROM concesionaria_autos.v_total_generado;

SELECT
  ve.marca,
  ve.modelo,
  COUNT(*) AS unidades_vendidas,
  SUM(vd.precio_venta) AS total_generado
FROM concesionaria_autos.venta_detalle vd
JOIN concesionaria_autos.vehiculo ve
  ON ve.id_vehiculo = vd.id_vehiculo
GROUP BY ve.marca, ve.modelo
ORDER BY unidades_vendidas DESC, total_generado DESC;

CREATE OR REPLACE VIEW concesionaria_autos.v_vehiculos_mas_vendidos AS
SELECT
  ve.marca,
  ve.modelo,
  COUNT(*) AS unidades_vendidas,
  SUM(vd.precio_venta) AS total_generado
FROM concesionaria_autos.venta_detalle vd
JOIN concesionaria_autos.vehiculo ve
  ON ve.id_vehiculo = vd.id_vehiculo
GROUP BY ve.marca, ve.modelo;

SELECT * FROM concesionaria_autos.v_vehiculos_mas_vendidos
ORDER BY unidades_vendidas DESC, total_generado DESC;

SELECT * FROM concesionaria_autos.v_total_generado;

SHOW COLUMNS FROM concesionaria_autos.vendedores;
SHOW COLUMNS FROM concesionaria_autos.venta;

INSERT INTO concesionaria_autos.clientes 
(apellido, telefono, email, documento)
VALUES 
('Gomez', '5551111', 'ana@email.com', '96111222');

SELECT id_cliente
FROM concesionaria_autos.clientes
WHERE email = 'ana@email.com';

SHOW COLUMNS FROM concesionaria_autos.vendedores;

INSERT INTO concesionaria_autos.vendedores
(nombre, apellido, email, telefono, activo, CREATED_)
VALUES
('Lautaro', 'Bianchi', 'lautarobianchi@tienda.com', '96333444', 1, NOW());

INSERT INTO concesionaria_autos.vehiculo
(vin, marca, modelo, precio_lista, estado, anio, color)
VALUES
('VIN00000000000011', 'Toyota', 'Corolla', 15000.00, 'DISPONIBLE', 2020, 'Blanco'),
('VIN00000000000022', 'Honda', 'Civic', 17000.00, 'DISPONIBLE', 2021, 'Negro');

SELECT id_vehiculo, vin
FROM concesionaria_autos.vehiculo
WHERE vin IN ('VIN00000000000011', 'VIN00000000000022');

INSERT INTO concesionaria_autos.venta (id_clientes, id_vendedor, subtotal, impuesto, total)
VALUES (1, 5, 0, 0, 0);

SELECT COUNT(*) AS cantidad_ventas
FROM concesionaria_autos.venta;

INSERT INTO concesionaria_autos.venta_detalle
(id_venta, id_vehiculo, precio_venta)
VALUES
(1, 1, 15000.00),
(1, 2, 1700.00);

SELECT * FROM concesionaria_autos.venta_detalle;

SELECT * FROM concesionaria_autos.v_total_generado;
SELECT * FROM concesionaria_autos.v_vehiculos_mas_vendidos;

SELECT id_detalle, id_venta, id_vehiculo, precio_venta
FROM concesionaria_autos.venta_detalle
WHERE id_venta = 1 AND id_vehiculo = 2;

UPDATE concesionaria_autos.venta_detalle
SET precio_venta = 17000.00
WHERE id_detalle = 2;

SELECT id_detalle, precio_venta
FROM concesionaria_autos.venta_detalle;

SELECT id_detalle, precio_venta
FROM concesionaria_autos.venta_detalle;

SELECT * FROM concesionaria_autos.v_total_generado;

SHOW CREATE TABLE concesionaria_autos.venta_detalle;

ALTER TABLE concesionaria_autos.venta_detalle
ADD CONSTRAINT fk_venta_detalle
FOREIGN KEY (id_venta)
REFERENCES concesionaria_autos.venta(id_venta)
ON DELETE RESTRICT
ON UPDATE CASCADE;

SHOW CREATE TABLE concesionaria_autos.venta_detalle;
