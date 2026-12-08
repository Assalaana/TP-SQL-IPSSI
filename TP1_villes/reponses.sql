-- TP1 · Villes et départements
-- Réponses aux questions de enonce.md
-- À exécuter après avoir chargé donnees.sql (dans ce dossier) :
--   USE tp_villes;
--   SOURCE donnees.sql
--   SOURCE reponses.sql
-- Lien entre les deux tables :
--   villes_france_free.ville_departement = departement.departement_code
-- La question 11 modifie les données : recharger donnees.sql pour repartir de zéro.


-- -----------------------------------------------------------------
-- Question 1
-- Les 10 villes les plus peuplées en 2012.
-- -----------------------------------------------------------------
SELECT ville_nom, ville_departement, ville_population_2012
FROM villes_france_free
ORDER BY ville_population_2012 DESC
LIMIT 10;


-- -----------------------------------------------------------------
-- Question 2
-- Les 50 villes ayant la plus faible superficie.
-- -----------------------------------------------------------------
SELECT ville_nom, ville_departement, ville_surface
FROM villes_france_free
ORDER BY ville_surface ASC
LIMIT 50;


-- -----------------------------------------------------------------
-- Question 3
-- Les départements d'outre-mer (numéro commençant par "97").
-- -----------------------------------------------------------------
SELECT departement_code, departement_nom
FROM departement
WHERE departement_code LIKE '97%'
ORDER BY departement_code;


-- -----------------------------------------------------------------
-- Question 4
-- Les 10 villes les plus peuplées en 2012, avec le nom du département.
-- -----------------------------------------------------------------
SELECT v.ville_nom, v.ville_population_2012, d.departement_nom
FROM villes_france_free v
JOIN departement d ON d.departement_code = v.ville_departement
ORDER BY v.ville_population_2012 DESC
LIMIT 10;


-- -----------------------------------------------------------------
-- Question 5
-- Chaque département avec son code et son nombre de communes,
-- en commençant par ceux qui en ont le plus.
-- -----------------------------------------------------------------
SELECT d.departement_nom, d.departement_code, COUNT(*) AS nb_communes
FROM departement d
JOIN villes_france_free v ON v.ville_departement = d.departement_code
GROUP BY d.departement_nom, d.departement_code
ORDER BY nb_communes DESC;


-- -----------------------------------------------------------------
-- Question 6
-- Les 10 plus grands départements en superficie
-- (somme des superficies de leurs villes, en km²).
-- -----------------------------------------------------------------
SELECT d.departement_nom, d.departement_code,
       ROUND(SUM(v.ville_surface), 2) AS superficie
FROM departement d
JOIN villes_france_free v ON v.ville_departement = d.departement_code
GROUP BY d.departement_nom, d.departement_code
ORDER BY superficie DESC
LIMIT 10;


-- -----------------------------------------------------------------
-- Question 7
-- Nombre de villes dont le nom commence par "Saint".
-- (inclut aussi "Sainte-…" et "Saintes", qui commencent par "Saint")
-- -----------------------------------------------------------------
SELECT COUNT(*) AS nb_villes_saint
FROM villes_france_free
WHERE ville_nom LIKE 'SAINT%';


-- -----------------------------------------------------------------
-- Question 8
-- Noms de villes utilisés par plusieurs communes,
-- les noms les plus fréquents en premier.
-- -----------------------------------------------------------------
SELECT ville_nom, COUNT(*) AS nb_communes
FROM villes_france_free
GROUP BY ville_nom
HAVING COUNT(*) > 1
ORDER BY nb_communes DESC, ville_nom;


-- -----------------------------------------------------------------
-- Question 9
-- Villes dont la superficie est supérieure à la superficie moyenne,
-- en une seule requête (sous-requête).
-- -----------------------------------------------------------------
SELECT ville_nom, ville_departement, ville_surface
FROM villes_france_free
WHERE ville_surface > (SELECT AVG(ville_surface) FROM villes_france_free)
ORDER BY ville_surface DESC;


-- -----------------------------------------------------------------
-- Question 10
-- Départements de plus de 2 millions d'habitants (population 2012).
-- -----------------------------------------------------------------
SELECT d.departement_nom, d.departement_code,
       SUM(v.ville_population_2012) AS population
FROM departement d
JOIN villes_france_free v ON v.ville_departement = d.departement_code
GROUP BY d.departement_nom, d.departement_code
HAVING SUM(v.ville_population_2012) > 2000000
ORDER BY population DESC;


-- -----------------------------------------------------------------
-- Question 11
-- Remplacer les tirets par des espaces pour les villes commençant
-- par "SAINT-" (colonne ville_nom, en majuscules).
-- -----------------------------------------------------------------
UPDATE villes_france_free
SET ville_nom = REPLACE(ville_nom, '-', ' ')
WHERE ville_nom LIKE 'SAINT-%';

-- Vérification : il ne reste plus de "SAINT-"
SELECT COUNT(*) AS reste_saint_tiret
FROM villes_france_free
WHERE ville_nom LIKE 'SAINT-%';

SELECT ville_nom
FROM villes_france_free
WHERE ville_nom LIKE 'SAINT %'
ORDER BY ville_nom
LIMIT 10;
