/* Wyœwietl listê numerów telefonu wszystkich w³aœcicieli mieszkañ, którzy posiadaj¹ ubezpieczone mieszkania, 
których data koñca polisy jest w terminie od 2026-02-21 do 2026-03-21, typ polisy to "Standard", posortowane 
rosn¹co wzglêdem iloœci dni od 2026-02-21 do daty koñca polisy.
*/

SELECT
  w.Nr_telefonu
FROM Polisy p
JOIN Mieszkania m ON m.Id_mieszkania = p.Id_mieszkania
JOIN Wlasciciele w ON w.Pesel = m.Pesel
WHERE p.Pakiet = 'Standard'
  AND p.Data_konca >= CONVERT(date,'2026-02-21')
  AND p.Data_konca <= CONVERT(date,'2026-03-21')
ORDER BY DATEDIFF(day, CONVERT(date,'2026-01-21'), p.Data_konca) ASC,
         w.Nr_telefonu ASC;
