DROP DATABASE IF EXISTS distribution_db;
CREATE DATABASE distribution_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE distribution_db;

CREATE TABLE `user` (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    zip INT,
    phone VARCHAR(20),
    city VARCHAR(100),
    email VARCHAR(150) NOT NULL UNIQUE,
    firstName VARCHAR(100),
    lastName VARCHAR(100),
    middleInitial VARCHAR(10),
    password VARCHAR(255) NOT NULL,
    state VARCHAR(100),
    street VARCHAR(150),
    role ENUM('CUSTOMER', 'ADMINISTRATOR')
        NOT NULL DEFAULT 'CUSTOMER'
) ENGINE=InnoDB;

CREATE TABLE product (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category VARCHAR(50),
    brand VARCHAR(50),
    description TEXT,
    active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE `order` (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL,
    total DECIMAL(10,2) NOT NULL DEFAULT 0,
    pay_method VARCHAR(30),
    address TEXT,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    user_id BIGINT NOT NULL,
    CONSTRAINT fk_order_user FOREIGN KEY (user_id)
        REFERENCES `user`(id)
) ENGINE=InnoDB;

CREATE TABLE item (
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_item_order FOREIGN KEY (order_id)
        REFERENCES `order`(id) ON DELETE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id)
        REFERENCES product(id)
) ENGINE=InnoDB;

-- Usuarios (IDs 1, 2 y 3)
INSERT INTO `user` (zip, phone, city, email, firstName, lastName, middleInitial, password, state, street, role) VALUES
(28001, '600-111-222', 'Madrid', 'admin@distribution.com', 'Ismael', 'García', 'A', 'admin123', 'Madrid', 'Calle Gran Vía 42', 'ADMINISTRATOR'),
(08001, '600-333-444', 'Barcelona', 'laura.perez@ejemplo.com', 'Laura', 'Pérez', 'M', '1234', 'Cataluña', 'Avinguda Diagonal 120', 'CUSTOMER'),
(41001, '600-555-666', 'Sevilla', 'carlos.ruiz@ejemplo.com', 'Carlos', 'Ruiz', NULL, '1234', 'Andalucía', 'Calle Sierpes 15', 'CUSTOMER');

-- Productos (IDs 1, 2, 3 y 4)
INSERT INTO product (name, price, stock, category, brand, description, active) VALUES
('Teclado Mecánico RGB', 69.99, 25, 'Periféricos', 'Logitech', 'Teclado mecánico con switches táctiles y retroiluminación personalizable', TRUE),
('Ratón Inalámbrico Pro', 45.50, 40, 'Periféricos', 'Razer', 'Ratón ergonómico ultraligero con sensor óptico de 16000 DPI', TRUE),
('Monitor 27 pulgadas 4K', 299.00, 10, 'Monitores', 'Dell', 'Panel IPS UHD con bordes ultrafinos y soporte ajustable', TRUE),
('Cable HDMI 2.1 Trenzado', 12.99, 0, 'Accesorios', 'UGREEN', 'Cable de alta velocidad 8K@60Hz de 2 metros (agotado/inactivo para pruebas)', FALSE);

-- Pedidos (IDs 1 y 2)
INSERT INTO `order` (status, total, pay_method, address, user_id) VALUES
('ENTREGADO', 115.49, 'TARJETA', 'Avinguda Diagonal 120, 08001 Barcelona', 2),
('PENDIENTE', 299.00, 'PAYPAL', 'Calle Sierpes 15, 41001 Sevilla', 3);

-- Líneas de pedido / Items
INSERT INTO item (order_id, product_id, name, quantity) VALUES
(1, 1, 'Teclado Mecánico RGB', 1),
(1, 2, 'Ratón Inalámbrico Pro', 1),
(2, 3, 'Monitor 27 pulgadas 4K', 1);