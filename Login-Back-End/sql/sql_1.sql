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
    role ENUM('CUSTOMER', 'ADMINISTRATOR') NOT NULL DEFAULT 'CUSTOMER'
) ENGINE=InnoDB;

CREATE TABLE product (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category VARCHAR(50),
    brand VARCHAR(50),
    description TEXT,
    image LONGBLOB,
    active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE stock_item (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    serial_number VARCHAR(120) NOT NULL UNIQUE,
    entry_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    product_id BIGINT NOT NULL,
    CONSTRAINT fk_stock_item_product FOREIGN KEY (product_id)
        REFERENCES product(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `order` (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('PENDING', 'COMPLETED') NOT NULL DEFAULT 'PENDING',
    total DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    pay_method VARCHAR(30),
    address TEXT,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    user_id BIGINT NOT NULL,
    CONSTRAINT fk_order_user FOREIGN KEY (user_id)
        REFERENCES `user`(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE item (
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_item_order FOREIGN KEY (order_id)
        REFERENCES `order`(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id)
        REFERENCES product(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Datos iniciales de prueba
INSERT INTO `user` (zip, phone, city, email, firstName, lastName, password, state, street, role) VALUES
(28041, '600111222', 'Madrid', 'admin@example.com', 'Admin', 'Sistema', '1234Ejemplo', 'Madrid', 'Calle Mayor 1', 'ADMINISTRATOR'),
(28041, '600333444', 'Madrid', 'cliente@example.com', 'Carlos', 'Ruiz', '1234Ejemplo', 'Madrid', 'Avenida de Andalucia 10', 'CUSTOMER');
INSERT INTO product (name, price, stock, category, brand, description, active) VALUES
('Tarjeta Grafica RTX 4060 8GB', 319.99, 2, 'Componentes', 'MSI', 'GPU GDDR6 8GB para gaming y desarrollo', TRUE),
('Memoria RAM DDR5 16GB', 74.50, 2, 'Componentes', 'Kingston', 'Modulo DDR5 5200MHz', TRUE);

INSERT INTO stock_item (serial_number, entry_date, product_id) VALUES
('SN-MSI-4060-0001', '2026-12-01 10:00:00', 1),
('SN-MSI-4060-0002', '2026-12-01 10:05:00', 1),
('SN-KNG-DDR5-0001', '2026-12-02 09:30:00', 2),
('SN-KNG-DDR5-0002', '2026-12-02 09:35:00', 2);

INSERT INTO `order` (status, total, pay_method, address, user_id) VALUES
('PENDING', 319.99, 'CARD', 'Avenida de Andalucia 10, Madrid', 2),
('COMPLETED', 74.50, 'PAYPAL', 'Avenida de Andalucia 10, Madrid', 2);

INSERT INTO item (order_id, product_id, quantity) VALUES
(1, 1, 1),
(2, 2, 1);