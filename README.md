# Base de données Service de Livraison (`delivery_service`)

Une base de données relationnelle MySQL conçue pour gérer les livreurs et leurs livraisons, incluant la création du schéma, l'insertion de données réalistes sur plusieurs mois, les opérations CRUD, les requêtes de recherche/filtrage et les calculs statistiques.

---

## Schéma de la base de données & Diagramme ERD

La base de données est composée de deux tables liées :

* **`couriers`** : Stocke les profils des livreurs (`id`, `name`, `phone`, `vehicle_type`, `description`).
* **`deliveries`** : Stocke les commandes de livraison liées à un livreur via une clé étrangère (`id`, `order_reference`, `description`, `amount`, `status`, `delivery_date`, `courier_id`).

### Diagramme Entité-Relation (ERD)

![Diagramme ERD](./ER-Diagram.jpg)

---

## 1. Création de la base de données et des tables (DDL)

Crée la base de données `delivery_service` ainsi que les deux tables avec leurs contraintes (`PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, `ENUM`, `CHECK` et `FOREIGN KEY`).

```sql
CREATE DATABASE IF NOT EXISTS delivery_service;
USE delivery_service;

DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS couriers;

CREATE TABLE couriers (
    id INT PRIMARY KEY AUTO_INCREMENT UNIQUE,
    name VARCHAR(50) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description TEXT NULL
);

CREATE TABLE deliveries (
    id INT PRIMARY KEY AUTO_INCREMENT UNIQUE,
    order_reference VARCHAR(20) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);
```

---

## 2. Insertion et manipulation des données (DML)

### Insertion des livreurs (6 enregistrements)
```sql
INSERT INTO couriers (name, phone, vehicle_type, description) VALUES
('salma', '0675746413', 'car', 'ajour'),
('salmat', '0636746413', 'motorcycle', 'disponible'),
('salmatan', '0675895413', 'motorcycle', 'abscent'),
('salmawat', '0675746136', 'car', 'ajour'),
('salmaton', '0675746085', 'motorcycle', 'ajour'),
('salimat', '0675742355', 'car', 'disponible');
```

### Insertion des livraisons (31 enregistrements sur 4 mois)
```sql
INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES
-- Septembre 2026
('CMD-001', 'Colis express documents juridiques', 85.00, 'delivered', '2026-09-04', 1),
('CMD-002', 'Livraison express repas restaurant', 65.50, 'delivered', '2026-09-11', 2),
('CMD-003', 'Carton pieces informatiques PC', 450.00, 'delivered', '2026-09-15', 4),
('CMD-004', 'Enveloppe urgente contrat bancaire', 50.00, 'delivered', '2026-09-19', 5),
('CMD-005', 'Colis fragile verrerie decoration', 320.00, 'delivered', '2026-09-23', 1),
('CMD-006', 'Commande pharmacie urgente', 110.00, 'delivered', '2026-09-28', 2),

-- Octobre 2026
('CMD-007', 'Equipement sportif et chaussures', 275.00, 'delivered', '2026-10-02', 6),
('CMD-008', 'Livraison express cle USB et disques', 95.00, 'delivered', '2026-10-06', 5),
('CMD-009', 'Lot fournitures bureau entreprise', 540.00, 'delivered', '2026-10-10', 4),
('CMD-010', 'Colis vetements pret-a-porter', 180.00, 'delivered', '2026-10-14', 1),
('CMD-011', 'Produits cosmetiques coffret cadeau', 210.00, 'delivered', '2026-10-19', 2),
('CMD-012', 'Machine a cafe expresso', 890.00, 'delivered', '2026-10-24', 4),
('CMD-013', 'Livraison express patisserie', 75.00, 'delivered', '2026-10-29', 5),

-- Novembre 2026
('CMD-014', 'Accessoires telephone et chargeurs', 130.00, 'delivered', '2026-11-03', 2),
('CMD-015', 'Outillage mecanique caisse metal', 620.00, 'delivered', '2026-11-07', 6),
('CMD-016', 'Colis livres scolaires et romans', 160.00, 'delivered', '2026-11-11', 1),
('CMD-017', 'Ecran moniteur 27 pouces fragile', 1250.00, 'delivered', '2026-11-15', 4),
('CMD-018', 'Livraison express bouquet fleurs', 140.00, 'delivered', '2026-11-18', 5),
('CMD-019', 'Panier courses alimentaires bio', 230.00, 'delivered', '2026-11-22', 1),
('CMD-020', 'Piece detachee automobile filtre', 310.00, 'delivered', '2026-11-25', 6),
('CMD-021', 'Colis express passeport et dossier', 60.00, 'delivered', '2026-11-28', 2),

-- Décembre 2026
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
```

### Modifier une livraison existante
```sql
UPDATE deliveries
SET amount = 70
WHERE id = 2;
```

### Supprimer une livraison existante
```sql
DELETE FROM deliveries
WHERE id = 4;
```

---

## 3. Recherche et filtrage des livraisons

**Afficher toutes les livraisons enregistrées :**
```sql
SELECT * FROM deliveries;
```

**Afficher uniquement les livraisons en attente :**
```sql
SELECT * FROM deliveries
WHERE status = 'pending';
```

**Afficher uniquement les livraisons effectuées :**
```sql
SELECT * FROM deliveries
WHERE status = 'delivered';
```

**Rechercher les livraisons dont le montant dépasse 500 DH :**
```sql
SELECT * FROM deliveries
WHERE amount > 500;
```

**Afficher les livraisons effectuées entre deux dates :**
```sql
SELECT * FROM deliveries
WHERE status = 'delivered'
  AND delivery_date BETWEEN '2026-09-04' AND '2026-09-28';
```

**Rechercher les livraisons associées à un livreur précis :**
```sql
SELECT * FROM deliveries
WHERE courier_id = 4;
```

**Rechercher les livraisons dont la description contient un mot précis :**
```sql
SELECT * FROM deliveries
WHERE description LIKE '%Colis%';
```

**Afficher les livraisons triées par montant ou par date :**
```sql
-- Par montant (du plus élevé au plus bas)
SELECT * FROM deliveries
ORDER BY amount DESC;

-- Par date (de la plus récente à la plus ancienne)
SELECT * FROM deliveries
ORDER BY delivery_date DESC;
```

**Afficher les 5 livraisons ayant les montants les plus élevés :**
```sql
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 5;
```

**Afficher les 10 dernières livraisons enregistrées :**
```sql
SELECT * FROM deliveries
ORDER BY id DESC
LIMIT 10;
```

---

## 4. Calculs et statistiques sur les livraisons

**Calculer le montant total des livraisons :**
```sql
SELECT SUM(amount) AS total_amount FROM deliveries;
```

**Calculer le montant total des livraisons effectuées :**
```sql
SELECT SUM(amount) AS total_delivered_amount
FROM deliveries
WHERE status = 'delivered';
```

**Calculer le montant total des livraisons en attente :**
```sql
SELECT SUM(amount) AS total_pending_amount
FROM deliveries
WHERE status = 'pending';
```

**Calculer le nombre total de livraisons :**
```sql
SELECT COUNT(*) AS total_deliveries FROM deliveries;
```

**Calculer le montant moyen des livraisons :**
```sql
SELECT AVG(amount) AS average_amount FROM deliveries;
```

**Identifier la livraison ayant le montant le plus élevé :**
```sql
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 1;
```

**Identifier la livraison ayant le montant le moins élevé :**
```sql
SELECT * FROM deliveries
ORDER BY amount ASC
LIMIT 1;
```

**Calculer le montant total des livraisons effectuées pendant un mois précis (ex. Septembre 2026) :**
```sql
SELECT SUM(amount) AS total_delivered_september
FROM deliveries
WHERE status = 'delivered'
  AND YEAR(delivery_date) = 2026
  AND MONTH(delivery_date) = 9;
```

**Calculer le nombre total de livraisons effectuées pendant un mois précis (ex. Octobre 2026) :**
```sql
SELECT COUNT(*) AS total_deliveries_october
FROM deliveries
WHERE status = 'delivered'
  AND MONTH(delivery_date) = 10;
```
