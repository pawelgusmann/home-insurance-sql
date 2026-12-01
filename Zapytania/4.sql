/* Agenci: wyœwietl listê agentów (imiê, nazwisko) oraz liczbê rozpatrywanych szkód,
które nie zosta³y zaakceptowane (Zaakceptowana = 0); posortuj malej¹co po tej liczbie
(dodatkowo alfabetycznie po nazwisku i imieniu). 
*/

SELECT
  a.Imie,
  a.Nazwisko,
  COALESCE(SUM(CASE WHEN zs.Zaakceptowana = 0 THEN 1 ELSE 0 END),0) AS Suma_szkod_niezaakcept
FROM Agenci a
LEFT JOIN Zgloszenia_szkod zs ON zs.Email = a.Email
GROUP BY a.Imie, a.Nazwisko
ORDER BY Suma_szkod_niezaakcept DESC, a.Nazwisko ASC, a.Imie ASC;