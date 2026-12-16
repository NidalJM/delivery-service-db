CREATE DATABASE IF NOT EXISTS delivery_service;
USE delivery_service;
DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS couriers;
CREATE TABLE couriers(
    id INT PRIMARY KEY AUTO_INCREMENT UNIQUE ,
    name VARCHAR(50) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle','car') NOT NULL,
    description TEXT NULL
);
CREATE TABLE deliveries(
    id INT PRIMARY KEY AUTO_INCREMENT UNIQUE,
    order_reference VARCHAR(20) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK ( amount > 0 ),
    status ENUM('pending','delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,

    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);

INSERT INTO couriers (name, phone, vehicle_type, description)
    VALUES ('salma', '0675746413', 'car', 'ajour');
INSERT INTO couriers (name, phone, vehicle_type, description)
    VALUES ('salmat', '0636746413', 'motorcycle', 'disponible');
INSERT INTO couriers (name, phone, vehicle_type, description)
    VALUES ('salmatan', '0675895413', 'motorcycle', 'abscent');
INSERT INTO couriers (name, phone, vehicle_type, description)
    VALUES ('salmawat', '0675746136', 'car', 'ajour');
INSERT INTO couriers (name, phone, vehicle_type, description)
    VALUES ('salmaton', '0675746085', 'motorcycle', 'ajour');
INSERT INTO couriers (name, phone, vehicle_type, description)
    VALUES ('salimat', '0675742355', 'car', 'disponible');
