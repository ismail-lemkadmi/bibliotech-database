# 📚 Bibliotech — Gestion d'une Médiathèque

## 📌 Présentation du projet

**Bibliotech** est un projet de conception et de gestion d'une base de données relationnelle pour une médiathèque.

L'objectif est de remplacer la gestion traditionnelle basée sur les cahiers et les tableurs par une base de données structurée permettant de gérer efficacement les adhérents, les ouvrages, les catégories et les prêts.

Ce projet a été réalisé dans le cadre de la formation **YouCode – UM6P**.

---

## 🎯 Objectifs

- Gérer les informations des adhérents.
- Enregistrer les ouvrages disponibles dans la médiathèque.
- Organiser les ouvrages par catégories.
- Gérer les prêts et les retours.
- Faciliter la recherche et la consultation des données.
- Produire des statistiques à partir des données enregistrées.

---

## 🗄️ Structure de la base de données

La base de données s'appelle `bibliotech_db`.

Elle contient les cinq tables suivantes :

| Table | Description |
|---|---|
| `adherent` | Stocke les informations des adhérents. |
| `ouvrage` | Stocke les informations des ouvrages. |
| `categorie` | Contient les catégories des ouvrages. |
| `pret` | Enregistre les prêts et les retours. |
| `ouvrage_categorie` | Gère la relation entre les ouvrages et les catégories. |

### 🔗 Relations principales

- Un adhérent peut effectuer plusieurs prêts.
- Un ouvrage peut apparaître dans plusieurs prêts.
- Un ouvrage peut appartenir à plusieurs catégories.
- Une catégorie peut contenir plusieurs ouvrages.

La table `ouvrage_categorie` permet de gérer la relation plusieurs-à-plusieurs entre `ouvrage` et `categorie`.

---

## 🛠️ Technologies utilisées

- **SQL**
- **MySQL**
- **MySQL Workbench** (environnement d'exécution, si utilisé)
- **Git & GitHub**
- **Draw.io** (conception du schéma ERD, si utilisé)

---

## 📁 Structure du projet

```text
Mediatheque/
│
├── schema.sql
├── seed.sql
├── queries.sql
├── README.md
│
└── docs/
    ├── ERD.pdf
    ├── ERD.png
    └── tests-manuels.md
```

---

## ⚙️ Installation et exécution

### Prérequis

- MySQL installé.
- Un outil permettant d'exécuter les scripts SQL, comme MySQL Workbench.

### Étape 1 : Créer la base de données et les tables

Exécuter le fichier :

```sql
schema.sql
```

Ce script crée la base de données `bibliotech_db` ainsi que ses tables et leurs relations.

### Étape 2 : Insérer les données de test

Exécuter le fichier :

```sql
seed.sql
```

Ce script insère les données nécessaires aux tests :

- Au moins 10 adhérents.
- Au moins 20 ouvrages.
- Au moins 15 prêts.
- Des catégories et leurs associations avec les ouvrages.

### Étape 3 : Interroger les données

Exécuter le fichier :

```sql
queries.sql
```

Ce fichier contient des requêtes SQL documentées permettant de consulter, filtrer, trier, relier et analyser les données.

---

## 🔍 Requêtes SQL

Le fichier `queries.sql` contient notamment :

- `SELECT` : consulter les données.
- `WHERE` : filtrer les résultats.
- `ORDER BY` : trier les résultats.
- `LIMIT` : limiter le nombre de résultats.
- `INNER JOIN` : relier les données correspondantes.
- `LEFT JOIN` : conserver toutes les lignes de la table principale.
- `COUNT()` : compter les enregistrements.
- `SUM()` et `AVG()` : effectuer des calculs.
- `GROUP BY` : regrouper les données.
- `HAVING` : filtrer les groupes.

---

## 🧪 Tests et validation

Les tests manuels sont documentés dans :

`docs/tests-manuels.md`

Ils permettent de vérifier notamment :

- La création correcte de la base de données.
- La création des tables et des relations.
- L'insertion des données de test.
- Le respect des clés primaires et étrangères.
- Le bon fonctionnement des requêtes SQL.
- L'affichage correct des résultats.

---

## 📊 Schéma ERD

Le schéma entité-relation (ERD) est disponible dans le dossier `docs/`.

Il présente les tables, leurs attributs, les clés primaires, les clés étrangères et les relations entre les entités.
