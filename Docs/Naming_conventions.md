# Naming Conventions

Ce document présente les naming conventions utilisées pour les schemas, tables, views, colonnes et autres objets dans le **data warehouse**.

## Table des matières

1. [Principes généraux](#principes-généraux)
2. [Naming Conventions des tables](#naming-conventions-des-tables)
   - [Règles Bronze](#règles-bronze)
   - [Règles Silver](#règles-silver)
   - [Règles Gold](#règles-gold)
3. [Naming Conventions des colonnes](#naming-conventions-des-colonnes)
   - [Surrogate Keys](#surrogate-keys)
   - [Colonnes techniques](#colonnes-techniques)
4. [Stored Procedure](#stored-procedure)

## Principes généraux

- **Naming Conventions :** Utilisez le `snake_case`, avec des lettres minuscules et des underscores (`_`) pour séparer les mots.
- **Langue :** Utilisez l'anglais pour tous les noms.
- **Éviter les reserved words :** N'utilisez pas de reserved words SQL comme noms d'objets.

## Naming Conventions des tables

### Règles Bronze

- Tous les noms doivent commencer par le nom du source system, et les noms de tables doivent correspondre à leurs noms d'origine sans renommage.
- `<sourcesystem>_<entity>`
  - `<sourcesystem>` : Nom du source system (ex. `crm`, `erp`).
  - `<entity>` : Nom exact de la table provenant du source system.
- **Exemple :** `crm_customer_info` → Informations client provenant du système CRM.

### Règles Silver

- Tous les noms doivent commencer par le nom du source system, et les noms de tables doivent correspondre à leurs noms d'origine sans renommage.
- `<sourcesystem>_<entity>`
  - `<sourcesystem>` : Nom du source system (ex. `crm`, `erp`).
  - `<entity>` : Nom exact de la table provenant du source system.
- **Exemple :** `crm_customer_info` → Informations client provenant du système CRM.

### Règles Gold

- Tous les noms doivent être explicites et alignés sur le business, en commençant par le préfixe de catégorie.
- `<category>_<entity>`
  - `<category>` : Décrit le rôle de la table, comme `dim` (dimension) ou `fact` (fact table).
  - `<entity>` : Nom descriptif de la table, aligné sur le domaine business (ex. `customers`, `products`, `sales`).
- **Exemples :**
  - `dim_customers` → Dimension table pour les données clients.
  - `fact_sales` → Fact table contenant les transactions de ventes.

#### Glossaire des patterns de catégories

| Pattern | Signification | Exemple(s) |
| --- | --- | --- |
| `dim_` | Dimension table | `dim_customer`, `dim_product` |
| `fact_` | Fact table | `fact_sales` |
| `report_` | Report table | `report_customers`, `report_sales_monthly` |

## Naming Conventions des colonnes

### Surrogate Keys

- Toutes les primary keys des dimension tables doivent utiliser le suffixe `_key`.
- `<table_name>_key`
  - `<table_name>` : Fait référence au nom de la table ou de l'entité à laquelle la clé appartient.
  - `_key` : Suffixe indiquant que cette colonne est une surrogate key.
- **Exemple :** `customer_key` → Surrogate key dans la table `dim_customers`.

### Colonnes techniques

- Toutes les colonnes techniques doivent commencer par le préfixe `dwh_`, suivi d'un nom descriptif indiquant l'objectif de la colonne.
- `dwh_<column_name>`
  - `dwh` : Préfixe réservé exclusivement aux metadata générées par le système.
  - `<column_name>` : Nom descriptif indiquant l'objectif de la colonne.
- **Exemple :** `dwh_create_date` → Colonne générée par le système utilisée pour stocker la date à laquelle l'enregistrement a été chargé dans le data warehouse.

## Stored Procedure

Toutes les stored procedures utilisées pour le chargement des données doivent suivre le pattern de nommage :

`load_<layer>`

- `<layer>` : Représente le layer en cours de chargement, tel que `bronze`, `silver` ou `gold`.
- **Exemples :**
  - `load_bronze` → Stored procedure permettant de charger les données dans le Bronze Layer.
  - `load_silver` → Stored procedure permettant de charger les données dans le Silver Layer.
