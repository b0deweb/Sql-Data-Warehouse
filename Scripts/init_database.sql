/*
=============================================================
Création de la Database et des Schemas
=============================================================
Objectif du script :
    Ce script crée une nouvelle database nommée 'DataWarehouse' après avoir vérifié si elle existe déjà. 
    Si la database existe, elle est supprimée (dropped) puis recréée. De plus, le script configure trois schemas 
    au sein de la database : 'Bronze', 'Silver' et 'Gold'.

ATTENTION :
    L'exécution de ce script supprimera l'intégralité de la database 'DataWarehouse' si elle existe. 
    Toutes les données présentes dans la database seront définitivement supprimées. Procédez avec prudence 
    et assurez-vous d'avoir des backups appropriés avant d'exécuter ce script.
*/
USE master;
GO

-- Supprimer (drop) si elle existe et recréer la database 'DataWarehouse'
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Creation de la database 'DataWarehouse'
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Schemas
CREATE SCHEMA Bronze;
GO

CREATE SCHEMA Silver;
GO

CREATE SCHEMA Gold;
GO
