USE tifosi;

-- 0) Normalise une focaccia au nom vide
UPDATE focaccia
SET nom = 'Speciale'
WHERE TRIM(IFNULL(nom,'')) = ''
LIMIT 1;

-- 1) S'assurer que tous les ingrédients utilisés existent
INSERT IGNORE INTO ingredient (nom) VALUES
('Base Tomate'),('Base crème'),('Mozarella'),('Gorgonzola'),('Emmental'),
('Raclette'),('Salami'),('Ananas'),('Jambon cuit'),('Bacon'),
('Oeuf'),('Oignon'),('Pomme de terre'),('Olive verte'),('Olive noire'),
('Tomate cerise'),('Ail'),('Champignon');

-- 2) Insérer les liaisons manquantes (toutes les recettes)
INSERT INTO focaccia_ingredient (id_focaccia, id_ingredient, quantite)
SELECT f.id_focaccia, i.id_ingredient, x.qty
FROM (
  -- Mozaccia
  SELECT 'Mozaccia'        AS fnom, 'Base Tomate'   AS inom, 1 AS qty UNION ALL
  SELECT 'Mozaccia'        AS fnom, 'Mozarella'     AS inom, 2 AS qty UNION ALL
  SELECT 'Mozaccia'        AS fnom, 'Olive verte'   AS inom, 4 AS qty UNION ALL
  SELECT 'Mozaccia'        AS fnom, 'Tomate cerise' AS inom, 1 AS qty UNION ALL

  -- Gorgonzollaccia
  SELECT 'Gorgonzollaccia' AS fnom, 'Base crème'    AS inom, 1 AS qty UNION ALL
  SELECT 'Gorgonzollaccia' AS fnom, 'Gorgonzola'    AS inom, 2 AS qty UNION ALL
  SELECT 'Gorgonzollaccia' AS fnom, 'Oignon'        AS inom, 1 AS qty UNION ALL

  -- Emmentalaccia
  SELECT 'Emmentalaccia'   AS fnom, 'Base crème'    AS inom, 1 AS qty UNION ALL
  SELECT 'Emmentalaccia'   AS fnom, 'Emmental'      AS inom, 2 AS qty UNION ALL
  SELECT 'Emmentalaccia'   AS fnom, 'Jambon cuit'   AS inom, 1 AS qty UNION ALL

  -- Raclaccia
  SELECT 'Raclaccia'       AS fnom, 'Raclette'      AS inom, 2 AS qty UNION ALL
  SELECT 'Raclaccia'       AS fnom, 'Jambon cuit'   AS inom, 1 AS qty UNION ALL
  SELECT 'Raclaccia'       AS fnom, 'Tomate cerise' AS inom, 1 AS qty UNION ALL
  SELECT 'Raclaccia'       AS fnom, 'Ail'           AS inom, 1 AS qty UNION ALL

  -- Hawaienne
  SELECT 'Hawaienne'       AS fnom, 'Base Tomate'   AS inom, 1 AS qty UNION ALL
  SELECT 'Hawaienne'       AS fnom, 'Ananas'        AS inom, 3 AS qty UNION ALL
  SELECT 'Hawaienne'       AS fnom, 'Jambon cuit'   AS inom, 1 AS qty UNION ALL
  SELECT 'Hawaienne'       AS fnom, 'Mozarella'     AS inom, 2 AS qty UNION ALL

  -- Américaine (⚠️ ta focaccia qui manque : on force les 4)
  SELECT 'Américaine'      AS fnom, 'Base Tomate'   AS inom, 1 AS qty UNION ALL
  SELECT 'Américaine'      AS fnom, 'Bacon'         AS inom, 1 AS qty UNION ALL
  SELECT 'Américaine'      AS fnom, 'Oeuf'          AS inom, 1 AS qty UNION ALL
  SELECT 'Américaine'      AS fnom, 'Oignon'        AS inom, 1 AS qty UNION ALL

  -- Paysanne
  SELECT 'Paysanne'        AS fnom, 'Base crème'    AS inom, 1 AS qty UNION ALL
  SELECT 'Paysanne'        AS fnom, 'Pomme de terre' AS inom, 2 AS qty UNION ALL
  SELECT 'Paysanne'        AS fnom, 'Oignon'        AS inom, 1 AS qty UNION ALL
  SELECT 'Paysanne'        AS fnom, 'Bacon'         AS inom, 1 AS qty UNION ALL

  -- Tradizione
  SELECT 'Tradizione'      AS fnom, 'Base Tomate'   AS inom, 1 AS qty UNION ALL
  SELECT 'Tradizione'      AS fnom, 'Mozarella'     AS inom, 2 AS qty UNION ALL
  SELECT 'Tradizione'      AS fnom, 'Tomate cerise' AS inom, 1 AS qty UNION ALL
  SELECT 'Tradizione'      AS fnom, 'Olive noire'   AS inom, 4 AS qty UNION ALL

  -- Speciale (ex-« vide »)
  SELECT 'Speciale'        AS fnom, 'Base Tomate'   AS inom, 1 AS qty UNION ALL
  SELECT 'Speciale'        AS fnom, 'Mozarella'     AS inom, 2 AS qty UNION ALL
  SELECT 'Speciale'        AS fnom, 'Tomate cerise' AS inom, 1 AS qty UNION ALL
  SELECT 'Speciale'        AS fnom, 'Olive noire'   AS inom, 4 AS qty
) AS x
JOIN focaccia  f ON TRIM(f.nom) = TRIM(x.fnom)
JOIN ingredient i ON TRIM(i.nom) = TRIM(x.inom)
LEFT JOIN focaccia_ingredient fi
  ON fi.id_focaccia = f.id_focaccia AND fi.id_ingredient = i.id_ingredient
WHERE fi.id_focaccia IS NULL;  -- n’insère que ce qui manque
