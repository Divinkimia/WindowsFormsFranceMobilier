-- Contrainte UNIQUE sur emp_login pour empêcher l'enregistrement de doublons
-- À exécuter sur la base FranceMobilier si la contrainte n'existe pas déjà.

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = 'UQ_employe_emp_login' AND object_id = OBJECT_ID('dbo.employe')
)
BEGIN
    ALTER TABLE [dbo].[employe]
    ADD CONSTRAINT [UQ_employe_emp_login] UNIQUE ([emp_login]);
    PRINT 'Contrainte UNIQUE sur emp_login ajoutée.';
END
ELSE
    PRINT 'La contrainte UQ_employe_emp_login existe déjà.';
GO
