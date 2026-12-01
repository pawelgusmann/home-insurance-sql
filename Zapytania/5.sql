/* Mieszkania bez ¿adnej polisy + dane w³aœciciela (imiê, nazwisko, email, telefon) 
*/

SELECT
  m.Id_mieszkania,
  m.Wojewodztwo,
  m.Miejscowosc,
  m.Ulica,
  m.Nr_mieszkania,
  w.Imie,
  w.Nazwisko,
  w.Email,
  w.Nr_telefonu
FROM Mieszkania m
JOIN Wlasciciele w
  ON w.Pesel = m.Pesel
LEFT JOIN Polisy p
  ON p.Id_mieszkania = m.Id_mieszkania
WHERE p.Id_polisy IS NULL
ORDER BY
  m.Wojewodztwo,
  m.Miejscowosc,
  m.Ulica,
  m.Nr_mieszkania;
