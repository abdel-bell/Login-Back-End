CREATE DATABASE IF NOT EXISTS distribution_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE distribution_db;

CREATE TABLE User (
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

CREATE TABLE orders (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL,
    total DECIMAL(10,2) NOT NULL DEFAULT 0,
    pay_method VARCHAR(30),
    address TEXT,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    user_id BIGINT NOT NULL,
    CONSTRAINT fk_orders_user FOREIGN KEY (user_id)
        REFERENCES User(id)
) ENGINE=InnoDB;

CREATE TABLE item (
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_item_order FOREIGN KEY (order_id)
        REFERENCES orders(id) ON DELETE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id)
        REFERENCES product(id)
) ENGINE=InnoDB;