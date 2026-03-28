CREATE DATABASE IF NOT EXISTS projetdb
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'adminlan'@'10.0.0.%' IDENTIFIED BY 'MotDePasse123!';
GRANT ALL PRIVILEGES ON projetdb.* TO 'adminlan'@'10.0.0.%';

USE projetdb;

CREATE TABLE IF NOT EXISTS produits (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  nom         VARCHAR(100) NOT NULL,
  prix        DECIMAL(10,2),
  stock       INT DEFAULT 0,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO produits (nom, prix, stock) VALUES
  ('Laptop Pro',     999.99, 15),
  ('Souris USB',      12.50, 80),
  ('Clavier AZERTY',  75.00, 30);

FLUSH PRIVILEGES;
