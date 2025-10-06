USE tifosi;

-- 1
SELECT nom FROM focaccia ORDER BY nom;

-- 2
SELECT COUNT(*) AS nb_ingredients FROM ingredient;

-- 3
SELECT ROUND(AVG(prix),2) AS prix_moyen_focaccia FROM focaccia;

-- 4
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom;

-- 5
SELECT i.nom
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom;

-- 6
SELECT f.nom, COUNT(fi.id_ingredient) AS nb_ingredients
FROM focaccia f
LEFT JOIN focaccia_ingredient fi ON fi.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom;

-- 7
SELECT f.nom
FROM focaccia f
JOIN focaccia_ingredient fi ON fi.id_focaccia = f.id_focaccia
GROUP BY f.nom
ORDER BY COUNT(fi.id_ingredient) DESC
LIMIT 1;

-- 8
SELECT DISTINCT f.nom
FROM focaccia f
JOIN focaccia_ingredient fi ON fi.id_focaccia = f.id_focaccia
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail';

-- 9
SELECT i.nom
FROM ingredient i
LEFT JOIN focaccia_ingredient fi ON fi.id_ingredient = i.id_ingredient
WHERE fi.id_ingredient IS NULL;

-- 10
SELECT f.nom
FROM focaccia f
WHERE f.id_focaccia NOT IN (
  SELECT fi.id_focaccia
  FROM focaccia_ingredient fi
  JOIN ingredient i ON i.id_ingredient = fi.id_ingredient
  WHERE i.nom = 'Champignon'
);
