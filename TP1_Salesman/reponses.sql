-- TP1 · Salesman : vendeurs, clients et commandes
-- Réponses aux questions de enonce.md
-- À exécuter après avoir chargé donnees.sql :
--   USE tp1;
--   SOURCE donnees.sql   (depuis ce dossier)


-- -----------------------------------------------------------------
-- Question 1
-- Vendeurs originaires de Paris ou de Rome.
-- -----------------------------------------------------------------
SELECT salesman_id, name, city, commission
FROM salesman
WHERE city IN ('Paris', 'Rome');


-- -----------------------------------------------------------------
-- Question 2
-- Commandes entre 500 et 4 000 (bornes incluses),
-- sauf les montants 948,50 et 1983,43.
-- -----------------------------------------------------------------
SELECT ord_no, purch_amt, ord_date, customer_id, salesman_id
FROM orders
WHERE purch_amt BETWEEN 500 AND 4000
  AND purch_amt NOT IN (948.50, 1983.43);


-- -----------------------------------------------------------------
-- Question 3
-- Vendeurs qui ne vivent pas dans la même ville que leurs clients
-- et dont la commission dépasse 12 %.
-- -----------------------------------------------------------------

-- Ajout du vendeur demandé par l'énoncé
INSERT INTO salesman (salesman_id, name, city, commission) VALUES
(5017, 'OJ Simpsons', 'Florida', 0.15);

SELECT c.cust_name, c.city, s.name, s.city, s.commission
FROM customer c
JOIN salesman s ON c.salesman_id = s.salesman_id
WHERE c.city <> s.city
  AND s.commission > 0.12;


-- -----------------------------------------------------------------
-- Question 4
-- Détails de chaque commande avec le client et le vendeur.
-- -----------------------------------------------------------------
SELECT o.ord_no, o.ord_date, o.purch_amt,
       c.cust_name, c.grade,
       s.name, s.commission
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
JOIN salesman s ON o.salesman_id = s.salesman_id;


-- -----------------------------------------------------------------
-- Question 5
-- Jointure des 3 tables où chaque colonne commune n'apparaît qu'une fois.
-- Remarque : customer et salesman ont toutes deux une colonne "city",
-- donc NATURAL JOIN relie aussi sur la ville : seules les commandes
-- où le client et le vendeur habitent la même ville sont renvoyées.
-- -----------------------------------------------------------------
SELECT *
FROM orders
NATURAL JOIN customer
NATURAL JOIN salesman;


-- -----------------------------------------------------------------
-- Question 6
-- Rapport des clients et de leurs commandes, trié par date croissante,
-- pour voir si chaque client a passé une commande ou non.
-- LEFT JOIN garde aussi les clients sans commande (colonnes à NULL).
-- -----------------------------------------------------------------
SELECT c.cust_name, c.city, o.ord_no, o.ord_date, o.purch_amt
FROM customer c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.ord_date;
