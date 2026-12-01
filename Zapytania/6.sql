/* Ubezpieczone mieszkania w³aœciciela i najbli¿sze daty koñca polisy,
posortowane wed³ug najszybciej wygasaj¹cych u góry 
*/

SELECT
  w.Pesel,
  w.Imie,
  w.Nazwisko,
  m.Id_mieszkania,
  m.Wojewodztwo,
  m.Miejscowosc,
  m.Ulica,
  m.Nr_mieszkania,
  m.Powierzchnia,
  MIN(p.Data_konca) AS Data_konca_polisy
FROM Wlasciciele w
JOIN Mieszkania m ON m.Pesel = w.Pesel
JOIN Polisy p ON p.Id_mieszkania = m.Id_mieszkania
WHERE w.Imie = 'Jan'
  AND w.Nazwisko = 'Kowalski'
GROUP BY
  w.Pesel, w.Imie, w.Nazwisko,
  m.Id_mieszkania, m.Wojewodztwo, m.Miejscowosc, m.Ulica, m.Nr_mieszkania, m.Powierzchnia
ORDER BY
  Data_konca_polisy ASC;

