/* Zaleg³e nale¿noœci: p³atnoœci opóŸnione > 14 dni
klient (imiê, nazwisko), numer polisy, termin p³atnoœci, dni opóŸnienia
*/

SELECT
  w.Imie,
  w.Nazwisko,
  p.Id_polisy AS Numer_polisy,
  ps.Termin_platnosci,
  DATEDIFF(day, ps.Termin_platnosci, CONVERT(date, GETDATE())) AS Dni_opoznienia
FROM Platnosci_skladek ps
JOIN Polisy p      ON p.Id_polisy = ps.Id_polisy
JOIN Mieszkania m  ON m.Id_mieszkania = p.Id_mieszkania
JOIN Wlasciciele w ON w.Pesel = m.Pesel
WHERE ps.Status_platnosci = 'OpóŸniona'
  AND ps.Data_platnosci IS NULL
  AND ps.Termin_platnosci <= DATEADD(day, -14, CONVERT(date, GETDATE()))
ORDER BY Dni_opoznienia DESC, ps.Termin_platnosci ASC;
