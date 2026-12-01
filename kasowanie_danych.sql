DELETE FROM Platnosci_odszkodowan;
DBCC CHECKIDENT (Platnosci_odszkodowan, RESEED, 0);

DELETE FROM Zgloszenia_szkod;
DBCC CHECKIDENT (Zgloszenia_szkod, RESEED, 0);

DELETE FROM Platnosci_skladek;
DBCC CHECKIDENT (Platnosci_skladek, RESEED, 0);

DELETE FROM Polisy;
DBCC CHECKIDENT (Polisy, RESEED, 0);

DELETE FROM Miesz_Wyp;

DELETE FROM Wyposazenie;

DELETE FROM Mieszkania;
DBCC CHECKIDENT (Mieszkania, RESEED, 0);

DELETE FROM Wlasciciele;

DELETE FROM Agenci;

DELETE FROM Typy_polis;
