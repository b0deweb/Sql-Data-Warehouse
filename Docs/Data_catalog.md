# Data Catalog pour le Gold Layer

## Vue d'ensemble

Le **Gold Layer** correspond à la représentation des données au niveau business, structurée pour prendre en charge les cas d'usage d'analytics et de reporting. Il est composé de **dimension tables** et de **fact tables** dédiées à des business metrics spécifiques.

---

### 1. `Gold.dim_customers`

**Objectif :** Stocke les détails des clients enrichis avec des données démographiques et géographiques.

**Colonnes :**

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `customer_key` | `INT` | Surrogate key identifiant de manière unique chaque enregistrement client dans la dimension table. |
| `customer_id` | `INT` | Identifiant numérique unique attribué à chaque client. |
| `customer_number` | `NVARCHAR(50)` | Identifiant alphanumérique représentant le client, utilisé pour le suivi et le référencement. |
| `first_name` | `NVARCHAR(50)` | Le prénom du client, tel qu'enregistré dans le système. |
| `last_name` | `NVARCHAR(50)` | Le nom de famille du client. |
| `country` | `NVARCHAR(50)` | Le pays de résidence du client (ex. `'Australia'`). |
| `marital_status` | `NVARCHAR(50)` | L'état civil du client (ex. `'Married'`, `'Single'`). |
| `gender` | `NVARCHAR(50)` | Le genre du client (ex. `'Male'`, `'Female'`, `'n/a'`). |
| `birthdate` | `DATE` | La date de naissance du client, au format `YYYY-MM-DD` (ex. `1971-10-06`). |
| `create_date` | `DATE` | La date et l'heure auxquelles l'enregistrement du client a été créé dans le système. |

---

### 2. `Gold.dim_products`

**Objectif :** Fournit des informations sur les produits et leurs attributs.

**Colonnes :**

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `product_key` | `INT` | Surrogate key identifiant de manière unique chaque enregistrement produit dans la product dimension table. |
| `product_id` | `INT` | Identifiant unique attribué au produit pour le suivi interne et le référencement. |
| `product_number` | `NVARCHAR(50)` | Code alphanumérique structuré représentant le produit, souvent utilisé pour la catégorisation ou l'inventaire. |
| `product_name` | `NVARCHAR(50)` | Nom descriptif du produit, incluant les détails clés tels que le type, la couleur et la taille. |
| `category_id` | `NVARCHAR(50)` | Identifiant unique de la catégorie du produit, faisant le lien avec sa classification de haut niveau. |
| `category` | `NVARCHAR(50)` | Classification plus large du produit (ex. `Bikes`, `Components`) pour regrouper les articles associés. |
| `subcategory` | `NVARCHAR(50)` | Classification plus détaillée du produit au sein de la catégorie, telle que le type de produit. |
| `maintenance` | `NVARCHAR(50)` | Indique si le produit nécessite une maintenance (ex. `'Yes'`, `'No'`). |
| `cost` | `INT` | Le coût ou prix de base du produit, exprimé en unités monétaires. |
| `product_line` | `NVARCHAR(50)` | La product line ou série spécifique à laquelle le produit appartient (ex. `Road`, `Mountain`). |
| `start_date` | `DATE` | La date à laquelle le produit est devenu disponible à la vente ou à l'utilisation. |

---

### 3. `Gold.fact_sales`

**Objectif :** Stocke les données transactionnelles de ventes à des fins analytiques.

**Colonnes :**

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `order_number` | `NVARCHAR(50)` | Identifiant alphanumérique unique pour chaque commande client (ex. `'SO54496'`). |
| `product_key` | `INT` | Surrogate key reliant la commande à la product dimension table. |
| `customer_key` | `INT` | Surrogate key reliant la commande à la customer dimension table. |
| `order_date` | `DATE` | La date à laquelle la commande a été passée. |
| `shipping_date` | `DATE` | La date à laquelle la commande a été expédiée au client. |
| `due_date` | `DATE` | La date d'échéance du paiement de la commande. |
| `sales_amount` | `INT` | La valeur monétaire totale de la vente pour le line item, en unités monétaires entières (ex. `25`). |
| `quantity` | `INT` | Le nombre d'unités du produit commandées pour le line item (ex. `1`). |
| `price` | `INT` | Le prix unitaire du produit pour le line item, en unités monétaires entières (ex. `25`). |

