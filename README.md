# 🚀 Data Warehouse & Analytics Project

Bienvenue sur le repository du projet **Data Warehouse & Analytics** !

Ce projet présente une solution complète de **data warehousing** et d'**analytics**, depuis la construction d'un data warehouse moderne jusqu'à la génération d'insights exploitables. Conçu comme un projet de portfolio, il illustre les meilleures pratiques du secteur en **data engineering**, **data modeling** et **analytics**.

---

## 🏗️ Data Architecture

L'architecture de ce projet suit la **Medallion Architecture** structurée en trois couches (**Bronze**, **Silver** et **Gold**) :

<!-- Remplace le chemin ci-dessous par le lien vers ton schéma d'architecture si tu en as ajouté un dans le dépôt -->
![Data Architecture](Docs/Data_architecture.png)
1. **Bronze Layer** : Stocke les données brutes telles quelles depuis les systèmes sources. Les données sont ingérées à partir de fichiers CSV vers une base de données **SQL Server**.
2. **Silver Layer** : Applique les processus de *data cleansing*, de standardisation et de normalisation afin de fiabiliser et préparer les données pour l'analyse.
3. **Gold Layer** : Héberge les données prêtes pour le métier (*business-ready*), modélisées selon un **star schema** (tables de faits et de dimensions) optimisé pour le reporting et l'analytics.

---

## 📖 Project Overview

Ce projet couvre l'ensemble du cycle de vie de la donnée analytique :

- **Data Architecture** : Conception d'un *Modern Data Warehouse* reposant sur la Medallion Architecture (couches Bronze, Silver et Gold).
- **ETL Pipelines** : Extraction, transformation et chargement des données depuis les systèmes sources vers le data warehouse.
- **Data Modeling** : Développement de tables de faits (*fact tables*) et de tables de dimensions (*dimension tables*) optimisées pour les requêtes analytiques.
- **Analytics & Reporting** : Création de rapports et d'analyses basés sur SQL pour produire des insights actionnables.

---

## 🎯 Compétences & profils ciblés

Ce repository est une ressource pratique pour les professionnels, recruteurs et étudiants souhaitant explorer ou mettre en avant une expertise dans les domaines suivants :

- **SQL Development**
- **Data Architecture**
- **Data Engineering**
- **ETL Pipeline Development**
- **Data Modeling**

---

## 🛠️ Stack technique & outils

- **SGBD / Base de données** : SQL Server
- **Conteneurisation** : Docker
- **Environnement de développement** : VS Code
- **Langage** : SQL (T-SQL)
- **Formats sources** : Fichiers CSV
- **Architecture** : Medallion Architecture (Bronze / Silver / Gold) & Star Schema

---

## 🚀 Mise en place rapide

> *Section à adapter selon le nom exact de tes scripts et fichiers.*

1. Cloner ce repository :
   ```bash
   git clone [https://github.com/b0deweb/Sql-Data-Warehouse.git](https://github.com/b0deweb/Sql-Data-Warehouse.git)
   ```
2. Démarrer l'instance **SQL Server** dans un conteneur **Docker**.
3. Ouvrir le projet dans **VS Code** et se connecter au serveur SQL Server (par exemple via l'extension SQL Server / MSSQL).
4. Exécuter les scripts SQL dans l'ordre des couches :
   - Initialisation de la base et des schémas (`bronze`, `silver`, `gold`)
   - Chargement des fichiers CSV dans la **Bronze Layer**
   - Nettoyage et transformation vers la **Silver Layer**
   - Création des vues / tables analytiques dans la **Gold Layer**

---

## 👤 About Me

Je suis **Badr Mourafiq**, **Data Analyst** titulaire d'un **Bac +5 en Big Data & AI** et passionné par le monde des données.

Curieux et orienté impact métier, j'aime transformer des données brutes en informations fiables, en KPI clairs et en insights actionnables pour guider la prise de décision. Je m'appuie sur **SQL**, **Python** (**Pandas**, **NumPy**, **Polars**), **Databricks**, ainsi que des outils de BI et de visualisation comme **Power BI** et **Tableau**. J'intègre également l'**IA** au service de l'analyse de données — notamment l'**analyse prédictive**, le **forecasting**, la **détection d'anomalies**, la **segmentation client** et l'**IA générative** (Text-to-SQL, analyse de sentiments, automatisation d'insights) — afin d'aller au-delà du reporting descriptif et d'anticiper les tendances. Ce projet illustre ma rigueur sur la qualité des données et ma capacité à structurer l'information en amont pour produire des analyses décisionnelles fiables.

- **Data Analysis & BI** : Power BI, Tableau, KPI & Reporting, Storytelling, Analyse exploratoire (EDA)
- **Langages & Plateformes Data** : SQL, Python (Pandas, NumPy, Polars), Databricks, SQL Server, Docker
- **IA appliquée à la Data Analysis** : Analyse prédictive & Forecasting, Détection d'anomalies, Segmentation client, NLP & Analyse de sentiments, IA générative (Text-to-SQL, automatisation d'insights)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/badr-mourafiq)
[![Notion](https://img.shields.io/badge/Notion-000000?style=for-the-badge&logo=notion&logoColor=white)](https://beneficial-arrow-dca.notion.site/Data-Warehouse-Project-439a8471ecb98080a23fe061d4303332?source=copy_link)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/b0deweb)
[![Email](https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:mourafiqbadr@gmail.com)

---

⭐ Si ce projet t'est utile ou t'inspire, n'hésite pas à laisser une étoile sur le [repository](https://github.com/b0deweb/Sql-Data-Warehouse) !
