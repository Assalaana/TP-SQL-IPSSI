# TP SQL · IPSSI

Travaux pratiques SQL réalisés avec MySQL 8.

| Dossier | Sujet |
|---|---|
| [TP1_Salesman](TP1_Salesman/) | Vendeurs, clients et commandes (jointures) |
| [TP1_villes](TP1_villes/) | Villes et départements de France (tri, agrégats, sous-requête) |
| [TP2_commandes](TP2_commandes/) | Clients et commandes (agrégats, UPDATE, ALTER, DELETE) |

Chaque dossier contient :

- `enonce.md` : l'énoncé du TP
- `donnees.sql` : la création des tables et les données
- `reponses.sql` : les requêtes qui répondent aux questions
- `resultats.txt` : le résultat de chaque requête

## Lancer un TP

```sql
CREATE DATABASE IF NOT EXISTS tp1;
USE tp1;
SOURCE TP1_Salesman/donnees.sql
SOURCE TP1_Salesman/reponses.sql
```
