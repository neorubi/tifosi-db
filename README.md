# 🍕 Tifosi — Base de données MySQL (MariaDB)

Projet de conception et mise en œuvre d’une base de données pour le restaurant **Tifosi**.

## 🎯 Objectifs
- Concevoir le schéma relationnel (tables, PK/FK, contraintes).
- Créer et administrer la base `tifosi`.
- Importer des données de test (CSV fournis).
- Exécuter 10 requêtes de vérification.

## 🗂 Contenu du dépôt
tifosi-db/
├─ data/ # CSV fournis
│ ├─ boisson.csv
│ ├─ focaccia.csv
│ ├─ ingredient.csv
│ └─ marque.csv
├─ sql/
│ ├─ 01_create_schema.sql # création BDD + tables + contraintes
│ ├─ 02_seed_data.sql # import CSV (marque, ingredient, focaccia)
│ ├─ 02c_boisson_manual_insert.sql # import boissons (mappage marque)
│ ├─ 02_recipes.sql # liaisons focaccia <-> ingrédients (recettes)
│ └─ 03_test_queries.sql # 10 requêtes demandées
└─ test_results.txt # sorties des 10 requêtes


## ⚙️ Prérequis
- MariaDB/MySQL (ici XAMPP MariaDB 10.4, port **3307**).
- Compte : `root` sans mot de passe (en local).

> Optionnel (sécurité) : créer un utilisateur dédié :
```sql
CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'Tifosi!2025';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;
