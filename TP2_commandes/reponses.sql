-- TP2 · Clients et commandes
-- Réponses aux questions de enonce.md
-- À exécuter après avoir chargé donnees.sql (dans ce dossier) :
--   USE tp2;
--   SOURCE donnees.sql
--   SOURCE reponses.sql
-- Les questions 4, 6, 10, 11 et 14 modifient les données :
-- recharger donnees.sql pour repartir de zéro.


-- -----------------------------------------------------------------
-- Question 1
-- Client dont le prénom est "Muriel" et le mot de passe "test11",
-- le mot de passe étant enregistré en SHA1.
-- -----------------------------------------------------------------
SELECT *
FROM client
WHERE prenom = 'Muriel'
  AND password = SHA1('test11');


-- -----------------------------------------------------------------
-- Question 2
-- Produits présents sur plusieurs commandes.
-- -----------------------------------------------------------------
SELECT nom, COUNT(DISTINCT commande_id) AS nb_commandes
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1
ORDER BY nom;


-- -----------------------------------------------------------------
-- Question 3
-- Même liste, avec les identifiants des commandes associées.
-- -----------------------------------------------------------------
SELECT nom,
       COUNT(DISTINCT commande_id) AS nb_commandes,
       GROUP_CONCAT(DISTINCT commande_id ORDER BY commande_id) AS commandes
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1
ORDER BY nom;


-- -----------------------------------------------------------------
-- Question 4
-- Enregistrer le prix total de chaque ligne (prix unitaire x quantité).
-- -----------------------------------------------------------------
UPDATE commande_ligne
SET prix_total = quantite * prix_unitaire;

-- Vérification (10 premières lignes)
SELECT id, commande_id, nom, quantite, prix_unitaire, prix_total
FROM commande_ligne
ORDER BY id
LIMIT 10;


-- -----------------------------------------------------------------
-- Question 5
-- Montant total de chaque commande, avec sa date
-- et le prénom et nom du client.
-- -----------------------------------------------------------------
SELECT co.id AS commande_id,
       co.date_achat,
       cl.prenom,
       cl.nom,
       ROUND(SUM(li.prix_total), 2) AS montant_total
FROM commande co
JOIN client cl ON cl.id = co.client_id
JOIN commande_ligne li ON li.commande_id = co.id
GROUP BY co.id, co.date_achat, cl.prenom, cl.nom
ORDER BY co.id;


-- -----------------------------------------------------------------
-- Question 6
-- Enregistrer le montant total de chaque commande
-- dans le champ cache_prix_total.
-- -----------------------------------------------------------------
UPDATE commande co
JOIN (
    SELECT commande_id, SUM(prix_total) AS total
    FROM commande_ligne
    GROUP BY commande_id
) t ON t.commande_id = co.id
SET co.cache_prix_total = t.total;

-- Vérification
SELECT id, client_id, date_achat, reference, cache_prix_total
FROM commande
ORDER BY id;


-- -----------------------------------------------------------------
-- Question 7
-- Montant global des commandes pour chaque mois.
-- -----------------------------------------------------------------
SELECT DATE_FORMAT(date_achat, '%Y-%m') AS mois,
       ROUND(SUM(cache_prix_total), 2) AS montant_total
FROM commande
GROUP BY mois
ORDER BY mois;


-- -----------------------------------------------------------------
-- Question 8
-- Les 10 clients qui ont commandé le plus gros montant,
-- avec ce montant total.
-- -----------------------------------------------------------------
SELECT cl.id, cl.prenom, cl.nom,
       ROUND(SUM(co.cache_prix_total), 2) AS montant_total
FROM client cl
JOIN commande co ON co.client_id = cl.id
GROUP BY cl.id, cl.prenom, cl.nom
ORDER BY montant_total DESC
LIMIT 10;


-- -----------------------------------------------------------------
-- Question 9
-- Montant total des commandes pour chaque date.
-- -----------------------------------------------------------------
SELECT date_achat,
       ROUND(SUM(cache_prix_total), 2) AS montant_total
FROM commande
GROUP BY date_achat
ORDER BY date_achat;


-- -----------------------------------------------------------------
-- Question 10
-- Ajouter une colonne numérique "category" à la table commande.
-- -----------------------------------------------------------------
ALTER TABLE commande
ADD COLUMN category TINYINT UNSIGNED;

-- Vérification
DESCRIBE commande;


-- -----------------------------------------------------------------
-- Question 11
-- Remplir la catégorie selon le montant de la commande :
--   1 : moins de 200 €
--   2 : de 200 € à 500 €
--   3 : de 500 € à 1 000 €
--   4 : plus de 1 000 €
-- -----------------------------------------------------------------
UPDATE commande
SET category = CASE
    WHEN cache_prix_total < 200  THEN 1
    WHEN cache_prix_total < 500  THEN 2
    WHEN cache_prix_total < 1000 THEN 3
    ELSE 4
END;

-- Vérification
SELECT id, cache_prix_total, category
FROM commande
ORDER BY id;


-- -----------------------------------------------------------------
-- Question 12
-- Créer la table commande_category qui décrit les catégories.
-- -----------------------------------------------------------------
DROP TABLE IF EXISTS commande_category;
CREATE TABLE commande_category (
    id TINYINT UNSIGNED NOT NULL,
    descriptif VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- -----------------------------------------------------------------
-- Question 13
-- Insérer les 4 descriptifs de catégorie.
-- -----------------------------------------------------------------
INSERT INTO commande_category (id, descriptif) VALUES
(1, 'Commandes de moins de 200 €'),
(2, 'Commandes de 200 € à 500 €'),
(3, 'Commandes de 500 € à 1 000 €'),
(4, 'Commandes de plus de 1 000 €');

-- Vérification
SELECT * FROM commande_category;


-- -----------------------------------------------------------------
-- Question 14
-- Supprimer les commandes (et leurs lignes) antérieures
-- au 1er février 2019, en 2 requêtes.
-- On supprime d'abord les lignes, puis les commandes.
-- -----------------------------------------------------------------
DELETE li
FROM commande_ligne li
JOIN commande co ON co.id = li.commande_id
WHERE co.date_achat < '2019-02-01';

DELETE FROM commande
WHERE date_achat < '2019-02-01';

-- Vérification : il ne reste que des commandes à partir du 1er février
SELECT COUNT(*) AS nb_commandes, MIN(date_achat) AS premiere_date
FROM commande;

SELECT COUNT(*) AS nb_lignes
FROM commande_ligne;
