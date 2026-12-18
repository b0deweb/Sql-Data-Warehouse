# Projet Data Warehouse & Analytics

Bienvenue sur le repository du projet **Data Warehouse & Analytics** ! 🚀  
Je suis **Badr Mourafiq**, **Data Analyst**. Ce projet présente une solution complète de data warehousing et d'analytics, de la construction d'un data warehouse jusqu'à la génération d'insights exploitables. Conçu comme un projet de portfolio, il met en valeur les meilleures pratiques du secteur en data engineering et en analytics.

---
## 🏗️ Data Architecture

La data architecture de ce projet suit la **Medallion Architecture** avec les couches **Bronze**, **Silver** et **Gold** :
![Data Architecture](docs/data_architecture.png)

1. **Bronze Layer** : Stocke les données brutes telles quelles depuis les systèmes sources. Les données sont ingérées depuis des fichiers CSV vers une base de données SQL Server.
2. **Silver Layer** : Cette couche inclut les processus de data cleansing, de standardisation et de normalisation afin de préparer les données pour l'analyse.
3. **Gold Layer** : Héberge les données prêtes pour le métier (business-ready), modélisées selon un **star schema** nécessaire au reporting et à l'analytics.

---
## 📖 Project Overview

Ce projet comprend :

1. **Data Architecture** : Conception d'un Modern Data Warehouse utilisant la Medallion Architecture avec les couches **Bronze**, **Silver** et **Gold**.
2. **ETL Pipelines** : Extraction, transformation et chargement des données depuis les systèmes sources vers le data warehouse.
3. **Data Modeling** : Développement de tables de faits (**fact tables**) et de dimensions (**dimension tables**) optimisées pour les requêtes analytiques.
4. **Analytics & Reporting** : Création de rapports et de dashboards basés sur SQL pour générer des insights actionnables.

🎯 Ce repository est une excellente ressource pour les professionnels et les étudiants souhaitant mettre en avant leur expertise dans les domaines suivants :
- SQL Development
- Data Architect
- Data Engineering  
- ETL Pipeline Developer  
- Data Modeling  
- Data Analytics  

---
