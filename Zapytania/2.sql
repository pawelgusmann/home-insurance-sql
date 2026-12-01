/* Emaile w³aœcicieli: Gdañsk, ubezpieczone, status polisy aktywna, 
wyposa¿enie zawiera "monitoring", powierzchnia > 100 */

SELECT DISTINCT
  w.Email
FROM Mieszkania m
JOIN Wlasciciele w ON w.Pesel = m.Pesel
JOIN Polisy p ON p.Id_mieszkania = m.Id_mieszkania
JOIN Miesz_Wyp mw ON mw.Id_mieszkania = m.Id_mieszkania
WHERE m.Miejscowosc = N'Gdañsk'
  AND LOWER(p.Status) = 'aktywna'
  AND mw.Wyposazenie LIKE '%monitoring%'
  AND m.Powierzchnia > 100.00
ORDER BY w.Email;
