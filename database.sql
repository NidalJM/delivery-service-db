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


INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES
('CMD-001', 'Colis express documents juridiques', 85.00, 'delivered', '2026-09-04', 1),
('CMD-002', 'Livraison express repas restaurant', 65.50, 'delivered', '2026-09-11', 2),
('CMD-003', 'Carton pieces informatiques PC', 450.00, 'delivered', '2026-09-15', 4),
('CMD-004', 'Enveloppe urgente contrat bancaire', 50.00, 'delivered', '2026-09-19', 5),
('CMD-005', 'Colis fragile verrerie decoration', 320.00, 'delivered', '2026-09-23', 1),
('CMD-006', 'Commande pharmacie urgente', 110.00, 'delivered', '2026-09-28', 2),

('CMD-007', 'Equipement sportif et chaussures', 275.00, 'delivered', '2026-10-02', 6),
('CMD-008', 'Livraison express cle USB et disques', 95.00, 'delivered', '2026-10-06', 5),
('CMD-009', 'Lot fournitures bureau entreprise', 540.00, 'delivered', '2026-10-10', 4),
('CMD-010', 'Colis vetements pret-a-porter', 180.00, 'delivered', '2026-10-14', 1),
('CMD-011', 'Produits cosmetiques coffret cadeau', 210.00, 'delivered', '2026-10-19', 2),
('CMD-012', 'Machine a cafe expresso', 890.00, 'delivered', '2026-10-24', 4),
('CMD-013', 'Livraison express patisserie', 75.00, 'delivered', '2026-10-29', 5),

('CMD-014', 'Accessoires telephone et chargeurs', 130.00, 'delivered', '2026-11-03', 2),
('CMD-015', 'Outillage mecanique caisse metal', 620.00, 'delivered', '2026-11-07', 6),
('CMD-016', 'Colis livres scolaires et romans', 160.00, 'delivered', '2026-11-11', 1),
('CMD-017', 'Ecran moniteur 27 pouces fragile', 1250.00, 'delivered', '2026-11-15', 4),
('CMD-018', 'Livraison express bouquet fleurs', 140.00, 'delivered', '2026-11-18', 5),
('CMD-019', 'Panier courses alimentaires bio', 230.00, 'delivered', '2026-11-22', 1),
('CMD-020', 'Piece detachee automobile filtre', 310.00, 'delivered', '2026-11-25', 6),
('CMD-021', 'Colis express passeport et dossier', 60.00, 'delivered', '2026-11-28', 2),

('CMD-022', 'Imprimante laser bureau', 780.00, 'delivered', '2026-12-01', 4),
('CMD-023', 'Chaise ergonomique en kit', 950.00, 'delivered', '2026-12-03', 6),
('CMD-024', 'Colis textile tapis artisanal', 410.00, 'delivered', '2026-12-05', 1),
('CMD-025', 'Livraison express repas chaud', 55.00, 'delivered', '2026-12-07', 5),
('CMD-026', 'Clavier mecanique et souris gaming', 340.00, 'pending', '2026-12-09', 2),
('CMD-027', 'Carton produits entretien', 195.00, 'delivered', '2026-12-11', 1),
('CMD-028', 'Colis fragile parfum et flacons', 480.00, 'pending', '2026-12-13', 4),
('CMD-029', 'Livraison express optique lunettes', 290.00, 'pending', '2026-12-14', 5),
('CMD-030', 'Sac a dos ordinateur et cables', 220.00, 'pending', '2026-12-15', 6),
('CMD-031', 'Petit electromenager mixeur', 370.00, 'pending', '2026-12-16', 1);

UPDATE deliveries
    SET amount = 70
    WHERE id = 2;

DELETE FROM deliveries
    WHERE id = 4;

SELECT * FROM deliveries;

SELECT * FROM deliveries
    WHERE status  = 'pending';

SELECT * FROM deliveries
    WHERE status = 'delivered';

SELECT * FROM deliveries
    WHERE amount > 500;

SELECT * FROM deliveries
    WHERE status = 'delivered' AND delivery_date BETWEEN '2026-09-04' AND '2026-09-28';

SELECT * FROM deliveries
    WHERE courier_id = 4;

SELECT * FROM deliveries
    WHERE description LIKE '%Colis%';

SELECT * FROM deliveries
    ORDER BY amount DESC;

SELECT * FROM deliveries
    ORDER BY delivery_date DESC;

SELECT * FROM deliveries
    ORDER BY amount DESC LIMIT 5;

SELECT * FROM deliveries
    ORDER BY id DESC LIMIT 10;

SELECT SUM(amount) FROM deliveries;

SELECT SUM(amount) FROM deliveries
    WHERE status = 'delivered';

SELECT SUM(amount) FROM deliveries
    WHERE status = 'pending';

SELECT COUNT(*) FROM deliveries;

SELECT AVG(amount) FROM deliveries;

SELECT * FROM deliveries
    ORDER BY amount DESC LIMIT 1;

SELECT * FROM deliveries
    ORDER BY amount ASC LIMIT 1;

SELECT SUM(amount) FROM deliveries
    WHERE status ='delivered' AND MONTH(delivery_date) = '09';

SELECT COUNT(*) FROM deliveries
    WHERE status = 'delivered' AND MONTH(delivery_date) = '10';