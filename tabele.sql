CREATE TABLE Typy_polis (
    Pakiet VARCHAR(20) PRIMARY KEY,
    Koszt_pakietu DECIMAL(10,2) NOT NULL CHECK (Koszt_pakietu >= 0 AND Koszt_pakietu <= 1000000),
    Opis VARCHAR(255) NULL
);

CREATE TABLE Agenci (
    Email VARCHAR(50) PRIMARY KEY,
    Imie VARCHAR(30) NOT NULL,
    Nazwisko VARCHAR(50) NOT NULL,
    Nr_telefonu CHAR(9) NOT NULL CHECK (Nr_telefonu NOT LIKE '%[^0-9]%'),

    CONSTRAINT UQ_Agenci_Telefon UNIQUE (Nr_telefonu)
);

CREATE TABLE Wlasciciele (
    Pesel CHAR(11) PRIMARY KEY CHECK (Pesel NOT LIKE '%[^0-9]%'),
    Imie VARCHAR(30) NOT NULL,
    Nazwisko VARCHAR(50) NOT NULL,
    Email VARCHAR(50) NOT NULL,
    Nr_telefonu CHAR(9) NOT NULL CHECK (Nr_telefonu NOT LIKE '%[^0-9]%'),
    Nr_konta CHAR(26) NOT NULL CHECK (Nr_konta NOT LIKE '%[^0-9]%'),

    CONSTRAINT UQ_Wlasciciele_Email UNIQUE (Email),

    CONSTRAINT UQ_Wlasciciele_Nr_telefonu UNIQUE (Nr_telefonu),

    CONSTRAINT UQ_Wlasciciele_Nr_konta UNIQUE (Nr_konta)
);

CREATE TABLE Mieszkania (
    Id_mieszkania INT IDENTITY(1,1) PRIMARY KEY,
    Wojewodztwo VARCHAR(30) NOT NULL,
    Kod_pocztowy CHAR(6) NOT NULL,
    Miejscowosc VARCHAR(50) NOT NULL,
    Ulica VARCHAR(50) NOT NULL,
    Nr_mieszkania VARCHAR(10) NOT NULL,
    Znizka DECIMAL(5,2) NOT NULL CHECK (Znizka >= 0 AND Znizka <= 100),
    Powierzchnia DECIMAL(10,2) NOT NULL CHECK (Powierzchnia > 0 AND Powierzchnia <= 1000),

    Pesel CHAR(11) NOT NULL,
    CONSTRAINT FK_Mieszkania_Wlasciciele FOREIGN KEY (Pesel) REFERENCES Wlasciciele(Pesel),

    CONSTRAINT UQ_Mieszkania_Adres UNIQUE (Wojewodztwo, Kod_pocztowy, Miejscowosc, Ulica, Nr_mieszkania)
);

CREATE TABLE Wyposazenie (
    Wyposazenie VARCHAR(50) PRIMARY KEY,
    Opis VARCHAR(255) NOT NULL
);

CREATE TABLE Miesz_Wyp (
    Id_mieszkania INT NOT NULL,
    Wyposazenie VARCHAR(50) NOT NULL,

    PRIMARY KEY (Id_mieszkania, Wyposazenie),

    CONSTRAINT FK_Miesz_Wyp_Mieszkania FOREIGN KEY (Id_mieszkania) REFERENCES Mieszkania(Id_mieszkania),

    CONSTRAINT FK_Miesz_Wyp_Wyposazenie FOREIGN KEY (Wyposazenie) REFERENCES Wyposazenie(Wyposazenie) 
    ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Polisy (
    Id_polisy INT IDENTITY(1,1) PRIMARY KEY,
    Data_startu DATE NOT NULL,
    Data_konca DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,

    Pakiet VARCHAR(20) NOT NULL,
    Id_mieszkania INT NOT NULL,
    Email VARCHAR(50) NOT NULL,

    CONSTRAINT FK_Polisy_Typy FOREIGN KEY (Pakiet) REFERENCES Typy_polis(Pakiet),

    CONSTRAINT FK_Polisy_Mieszkania FOREIGN KEY (Id_mieszkania) REFERENCES Mieszkania(Id_mieszkania),

    CONSTRAINT FK_Polisy_Agenci FOREIGN KEY (Email) REFERENCES Agenci(Email)
);

CREATE TABLE Platnosci_skladek (
    Id_platnosci INT IDENTITY(1,1) PRIMARY KEY,
    Termin_platnosci DATE NOT NULL,
    Status_platnosci VARCHAR(20) NOT NULL,
    Metoda_platnosci VARCHAR(30) NOT NULL,
    Typ_dowodu_zakupu VARCHAR(30) NOT NULL,
    Data_platnosci DATE NULL,
    Kwota DECIMAL(10,2) NOT NULL CHECK (Kwota >= 0 AND Kwota <= 1000000),

    Id_polisy INT NOT NULL,

    CONSTRAINT FK_PlatnosciSkladek_Polisy FOREIGN KEY (Id_polisy) REFERENCES Polisy(Id_polisy)
);

CREATE TABLE Zgloszenia_szkod (
    Id_zgloszenia INT IDENTITY(1,1) PRIMARY KEY,
    Data_zdarzenia DATE NOT NULL,
    Opis_szkody VARCHAR(255) NOT NULL,
    Zadana_kwota_odszkodowania DECIMAL(10,2) NOT NULL CHECK (Zadana_kwota_odszkodowania >= 0),
    Zaakceptowana BIT NOT NULL,

    Id_polisy INT NOT NULL,
    Email VARCHAR(50) NOT NULL,

    CONSTRAINT FK_ZgloszeniaSzkod_Polisy FOREIGN KEY (Id_polisy) REFERENCES Polisy(Id_polisy),

    CONSTRAINT FK_ZgloszeniaSzkod_Agenci FOREIGN KEY (Email) REFERENCES Agenci(Email)
);

CREATE TABLE Platnosci_odszkodowan (
    Id_platnosci INT IDENTITY(1,1) PRIMARY KEY,
    Data_platnosci DATE NOT NULL,
    Wyplacona_kwota DECIMAL(10,2) NOT NULL CHECK (Wyplacona_kwota >= 0 AND Wyplacona_kwota <= 1000000),

    Id_zgloszenia INT NOT NULL,

    CONSTRAINT FK_PlatnosciOdszkodowan_Zgloszenia FOREIGN KEY (Id_zgloszenia) REFERENCES Zgloszenia_szkod(Id_zgloszenia)
);
