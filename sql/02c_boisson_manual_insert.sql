USE tifosi;

INSERT INTO boisson (id_boisson, nom, id_marque) VALUES
(1,  'Coca-cola zéro',              (SELECT id_marque FROM marque WHERE nom='Coca-cola')),
(2,  'Coca-cola original',          (SELECT id_marque FROM marque WHERE nom='Coca-cola')),
(3,  'Fanta citron',                (SELECT id_marque FROM marque WHERE nom='Coca-cola')),
(4,  'Fanta orange',                (SELECT id_marque FROM marque WHERE nom='Coca-cola')),
(5,  'Capri-sun',                   (SELECT id_marque FROM marque WHERE nom='Coca-cola')),
(6,  'Pepsi',                       (SELECT id_marque FROM marque WHERE nom='Pepsico')),
(7,  'Pepsi Max Zéro',              (SELECT id_marque FROM marque WHERE nom='Pepsico')),
(8,  'Lipton zéro citron',          (SELECT id_marque FROM marque WHERE nom='Pepsico')),
(9,  'Lipton Peach',                (SELECT id_marque FROM marque WHERE nom='Pepsico')),
(10, 'Monster energy ultra gold',   (SELECT id_marque FROM marque WHERE nom='Monster')),
(11, 'Monster energy ultra blue',   (SELECT id_marque FROM marque WHERE nom='Monster')),
(12, 'Eau de source',               (SELECT id_marque FROM marque WHERE nom='Cristalline'))
ON DUPLICATE KEY UPDATE
  nom = VALUES(nom),
  id_marque = VALUES(id_marque);
