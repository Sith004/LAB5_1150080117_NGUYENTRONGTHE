USE [LAB5_HamBam_Recording];
GO
IF SUSER_ID(N'lab5_user') IS NULL
    THROW 50001, 'Existing LAB5 server login is unavailable.', 1;
IF USER_ID(N'lab5_user') IS NULL
    CREATE USER [lab5_user] FOR LOGIN [lab5_user];
GRANT SELECT, INSERT ON dbo.HashHistory TO [lab5_user];
GRANT SELECT, INSERT ON dbo.PasswordUsers TO [lab5_user];
GRANT SELECT, INSERT ON dbo.CertificateHistory TO [lab5_user];
GO
