
-- Se connecter avec le compte sa

-- Création des connexions au serveur
IF  EXISTS (SELECT * FROM sys.server_principals WHERE name = N'fm_login') DROP LOGIN [fm_login];
CREATE LOGIN [fm_login] WITH PASSWORD='toto', DEFAULT_DATABASE=[FranceMobilier], DEFAULT_LANGUAGE=[Français], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF ;

IF  EXISTS (SELECT * FROM sys.server_principals WHERE name = N'fm_dr') DROP LOGIN [fm_dr];
CREATE LOGIN [fm_dr] WITH PASSWORD='toto', DEFAULT_DATABASE=[FranceMobilier], DEFAULT_LANGUAGE=[Français], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF ;

IF  EXISTS (SELECT * FROM sys.server_principals WHERE name = N'fm_rp') DROP LOGIN [fm_rp];
CREATE LOGIN [fm_rp] WITH PASSWORD='toto', DEFAULT_DATABASE=[FranceMobilier], DEFAULT_LANGUAGE=[Français], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF ;

IF  EXISTS (SELECT * FROM sys.server_principals WHERE name = N'fm_ve') DROP LOGIN [fm_ve];
CREATE LOGIN [fm_ve] WITH PASSWORD='toto', DEFAULT_DATABASE=[FranceMobilier], DEFAULT_LANGUAGE=[Français], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF ;

-- Choix de la BDD
USE [FranceMobilier];

-- Creation des roles et gestion des droits sur les objets de la BDD

-- Role SQL login 
CREATE ROLE R_LOGIN;

-- Droits dur les tables rôle R_LOGIN
GRANT SELECT ON employe TO R_LOGIN;


-- Role SQL direction 
CREATE ROLE R_DIRECTION;

-- Droits dur les tables rôle R_DIRECTION
GRANT SELECT, INSERT, UPDATE, DELETE ON categorie TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON client TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON contenir TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON employe TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON gamme TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON magasin TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE ON param TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON produit TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE ON stocker TO R_DIRECTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON vente TO R_DIRECTION;



-- Droits sur les vues rôle R_DIRECTION
GRANT SELECT ON vue_infosClient TO R_DIRECTION;
GRANT SELECT ON vue_infosVente TO R_DIRECTION;
GRANT SELECT ON vue_etatCdeFacture TO R_DIRECTION;

-- Autorisation d'éxécuter les procédure stockées rôle R_DIRECTION
GRANT EXECUTE ON annulerVente TO R_DIRECTION;
GRANT EXECUTE ON facturerVente TO R_DIRECTION;
GRANT EXECUTE ON getEmployeMagasin TO R_DIRECTION;
GRANT EXECUTE ON majStockerVente TO R_DIRECTION;
GRANT EXECUTE ON supprimerProduit TO R_DIRECTION;

-- Autorisation d'éxécuter les fonctions stockées rôle R_DIRECTION
GRANT EXECUTE ON getInfosClient TO R_DIRECTION;
GRANT EXECUTE ON getInfosVente TO R_DIRECTION;


-- Role SQL responsable
CREATE ROLE R_RESPONSABLE;

-- Droits dur les tables rôle R_RESPONSABLE
GRANT SELECT, INSERT, UPDATE, DELETE ON categorie TO R_RESPONSABLE;
GRANT SELECT, INSERT, UPDATE, DELETE ON client TO R_RESPONSABLE;
GRANT SELECT, INSERT, UPDATE, DELETE ON contenir TO R_RESPONSABLE;
GRANT SELECT, INSERT, UPDATE, DELETE ON employe TO R_RESPONSABLE;
GRANT SELECT, INSERT, UPDATE, DELETE ON gamme TO R_RESPONSABLE;
GRANT SELECT ON magasin TO R_RESPONSABLE;
GRANT SELECT ON param TO R_RESPONSABLE;
GRANT SELECT, INSERT, UPDATE, DELETE ON produit TO R_RESPONSABLE;
GRANT SELECT, INSERT, UPDATE ON stocker TO R_RESPONSABLE;
GRANT SELECT, INSERT, UPDATE, DELETE ON vente TO R_RESPONSABLE;




-- Droits sur les vues rôle R_RESPONSABLE
GRANT SELECT ON vue_infosClient TO R_RESPONSABLE;
GRANT SELECT ON vue_infosVente TO R_RESPONSABLE;
GRANT SELECT ON vue_etatCdeFacture TO R_RESPONSABLE;

-- Autorisation d'éxécuter les procédure stockées rôle R_RESPONSABLE
GRANT EXECUTE ON annulerVente TO R_RESPONSABLE;
GRANT EXECUTE ON facturerVente TO R_RESPONSABLE;
GRANT EXECUTE ON getEmployeMagasin TO R_RESPONSABLE;
GRANT EXECUTE ON majStockerVente TO R_RESPONSABLE;
GRANT EXECUTE ON supprimerProduit TO R_RESPONSABLE;

-- Autorisation d'éxécuter les fonctions stockées rôle R_RESPONSABLE
GRANT EXECUTE ON getInfosClient TO R_RESPONSABLE;
GRANT EXECUTE ON getInfosVente TO R_RESPONSABLE;


-- Role SQL vendeur 
CREATE ROLE R_VENDEUR;

-- Droits dur les tables rôle R_VENDEUR
GRANT SELECT ON categorie TO R_VENDEUR;
GRANT SELECT, INSERT, UPDATE ON client TO R_VENDEUR;
GRANT SELECT, INSERT, UPDATE, DELETE ON contenir TO R_VENDEUR;
GRANT SELECT ON employe TO R_VENDEUR;
GRANT SELECT ON gamme TO R_VENDEUR;
GRANT SELECT ON magasin TO R_VENDEUR;
GRANT SELECT ON param TO R_VENDEUR;
GRANT SELECT ON produit TO R_VENDEUR;
GRANT SELECT, INSERT, UPDATE ON stocker TO R_VENDEUR;
GRANT SELECT, INSERT, UPDATE ON vente TO R_VENDEUR;

-- Droits sur les vues rôle R_VENDEUR
GRANT SELECT ON vue_infosClient TO R_VENDEUR;
GRANT SELECT ON vue_infosVente TO R_VENDEUR;
GRANT SELECT ON vue_etatCdeFacture TO R_VENDEUR;

-- Autorisation d'éxécuter les procédure stockées rôle R_VENDEUR
GRANT EXECUTE ON annulerVente TO R_VENDEUR;
GRANT EXECUTE ON facturerVente TO R_VENDEUR;
GRANT EXECUTE ON getEmployeMagasin TO R_VENDEUR;
GRANT EXECUTE ON majStockerVente TO R_VENDEUR;

-- Autorisation d'éxécuter les fonctions stockées rôle R_VENDEUR
GRANT EXECUTE ON getInfosClient TO R_VENDEUR;
GRANT EXECUTE ON getInfosVente TO R_VENDEUR;



-- Création des utilisateurs France-Mobilier avec appartenance au rôle
IF  EXISTS (SELECT * FROM sys.database_principals WHERE name = N'fm_login') DROP USER [fm_login];
CREATE USER [fm_login] FOR LOGIN [fm_login] WITH DEFAULT_SCHEMA=[dbo] ;
EXEC sp_addrolemember 'R_LOGIN', 'fm_login'

IF  EXISTS (SELECT * FROM sys.database_principals WHERE name = N'fm_dr') DROP USER [fm_dr];
CREATE USER [fm_dr] FOR LOGIN [fm_dr] WITH DEFAULT_SCHEMA=[dbo] ;
EXEC sp_addrolemember 'R_DIRECTION', 'fm_dr'

IF  EXISTS (SELECT * FROM sys.database_principals WHERE name = N'fm_rp') DROP USER [fm_rp];
CREATE USER [fm_rp] FOR LOGIN [fm_rp] WITH DEFAULT_SCHEMA=[dbo] ;
EXEC sp_addrolemember 'R_RESPONSABLE', 'fm_rp'

IF  EXISTS (SELECT * FROM sys.database_principals WHERE name = N'fm_ve') DROP USER [fm_ve];
CREATE USER [fm_ve] FOR LOGIN [fm_ve] WITH DEFAULT_SCHEMA=[dbo] ;
EXEC sp_addrolemember 'R_VENDEUR', 'fm_ve'

