-- =========================================
-- 01_create_schema.sql (compatible MariaDB 10.4)
-- =========================================
DROP DATABASE IF EXISTS tifosi;
CREATE DATABASE tifosi CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE tifosi;

CREATE TABLE marque (
  id_marque INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  UNIQUE (nom)
) ENGINE=InnoDB;

CREATE TABLE boisson (
  id_boisson INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(120) NOT NULL,
  id_marque INT NOT NULL,
  UNIQUE (nom, id_marque),
  CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE ingredient (
  id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(120) NOT NULL,
  UNIQUE (nom)
) ENGINE=InnoDB;

CREATE TABLE focaccia (
  id_focaccia INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(120) NOT NULL,
  prix DECIMAL(8,2) NOT NULL,
  UNIQUE (nom)
) ENGINE=InnoDB;

CREATE TABLE focaccia_ingredient (
  id_focaccia   INT NOT NULL,
  id_ingredient INT NOT NULL,
  quantite      INT NOT NULL,
  PRIMARY KEY (id_focaccia, id_ingredient),
  CONSTRAINT fk_fi_focaccia
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_fi_ingredient
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE menu (
  id_menu     INT AUTO_INCREMENT PRIMARY KEY,
  nom         VARCHAR(120) NOT NULL,
