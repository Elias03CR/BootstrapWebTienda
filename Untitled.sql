DROP DATABASE tienda;
CREATE DATABASE tienda;
USE tienda;

CREATE TABLE productos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    precio DOUBLE,
    stock INT
);


INSERT INTO productos (nombre, precio, stock) VALUES
('Mouse', 6500, 20),
('Teclado', 12500, 10),
('Monitor', 95000, 5);
