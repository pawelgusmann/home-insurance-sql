/* Wp³ywy z polis per województwo w 01.01.2025–01.01.2026,
tylko mieszkania >20m2, koszty rosn¹co; poka¿ województwo i sumê 
*/

SELECT
  m.Wojewodztwo,
  SUM(ps.Kwota) AS Suma_wplywow
FROM Platnosci_skladek ps
JOIN Polisy p ON p.Id_polisy = ps.Id_polisy
JOIN Mieszkania m ON m.Id_mieszkania = p.Id_mieszkania
WHERE ps.Data_platnosci >= CONVERT(date,'2025-01-01')
  AND ps.Data_platnosci <  CONVERT(date,'2026-01-01')
  AND m.Powierzchnia > 20
  AND ps.Status_platnosci = 'Op³acona'
GROUP BY m.Wojewodztwo
ORDER BY Suma_wplywow ASC, m.Wojewodztwo ASC;
