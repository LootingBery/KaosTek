USE KaosTek
GO

CREATE TABLE dbo.postnumre(
    PostnummerID INT PRIMARY KEY IDENTITY(1,1),
    byNavn NVARCHAR(100) NOT NULL
)

CREATE TABLE dbo.kunder(
    KundeID INT PRIMARY KEY IDENTITY(1,1),
    Fornavn NVARCHAR(50) NOT NULL,
    Efternavn NVARCHAR(50) NOT NULL,
    Addresse NVARCHAR(255) NOT NULL,
    Postnummer INT NOT NULL
    FOREIGN KEY (Postnummer) REFERENCES dbo.postnumre(PostnummerID)
)

CREATE TABLE dbo.lager(
    VareID INT PRIMARY KEY IDENTITY(1,1),
    Antal INT NOT NULL,
    Vare NVARCHAR(100) NOT NULL,
    Pris DECIMAL(10, 2) NOT NULL
)

CREATE TABLE dbo.ordre(
    OrdreID INT PRIMARY KEY IDENTITY(1,1),
    KundeID INT NOT NULL
    FOREIGN KEY (KundeID) REFERENCES dbo.kunder(KundeID),
    OrdreDato DATE NOT NULL DEFAULT GETDATE(),
    VareID INT NOT NULL
    FOREIGN KEY (VareID) REFERENCES dbo.lager(VareID)
)