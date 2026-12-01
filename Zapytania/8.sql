/* P³atnoœci sk³adek z ostatniego miesi¹ca:
numer polisy, data p³atnoœci, kwota, status, metoda 
*/

SELECT
  ps.Id_polisy AS Numer_polisy,
  ps.Data_platnosci,
  ps.Kwota,
  ps.Status_platnosci,
  ps.Metoda_platnosci
FROM Platnosci_skladek ps
WHERE ps.Data_platnosci >= CONVERT(date,'2024-12-01')
  AND ps.Data_platnosci <  CONVERT(date,'2025-01-01')
ORDER BY ps.Data_platnosci DESC, ps.Id_polisy ASC;

