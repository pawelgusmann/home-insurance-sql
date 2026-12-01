SELECT * FROM Miesz_Wyp WHERE Wyposazenie = 'Alarm';

UPDATE Wyposazenie
SET Wyposazenie = 'Alarm+'
WHERE Wyposazenie = 'Alarm';

SELECT * FROM Miesz_Wyp WHERE Wyposazenie = 'Alarm+';

SELECT * FROM Miesz_Wyp WHERE Wyposazenie = 'Alarm';
