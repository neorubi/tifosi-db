-- =========================================
-- 02_seed_data.sql (MariaDB/XAMPP version)
-- =========================================
USE tifosi;
SET SESSION sql_mode = 'STRICT_ALL_TABLES';
START TRANSACTION;

-- 1) Marques
LOAD DATA LOCAL INFILE 'C:/Users/33666/OneDrive/Bureau/tifosi-db/data/marque.csv'
INTO TABLE marque
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(@id, @nom)
SET id_marque = NULLIF(@id,''), nom = TRIM(@nom);

-- 2) Ingrédients
LOAD DATA LOCAL INFILE 'C:/Users/33666/OneDrive/Bureau/tifosi-db/data/ingredient.csv'
INTO TABLE ingredient
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(@id, @nom)
SET id_ingredient = NULLIF(@id,''), nom = TRIM(@nom);

-- 3) Boissons
LOAD DATA LOCAL INFILE 'C:/Users/33666/OneDrive/Bureau/tifosi-db/data/boisson.csv'
INTO TABLE boisson
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(@id, @nom, @marque_nom)
SET id_boisson = NULLIF(@id,''), nom = TRIM(@nom),
    id_marque = (SELECT id_marque FROM marque WHERE nom = TRIM(@marque_nom));

-- 4) Focaccias
LOAD DATA LOCAL INFILE 'C:/Users/33666/OneDrive/Bureau/tifosi-db/data/focaccia.csv'
INTO TABLE focaccia
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(@id, @nom, @prix)
SET id_focaccia = NULLIF(@id,''), nom = TRIM(@nom), prix = CAST(@prix AS DECIMAL(8,2));

COMMIT;
