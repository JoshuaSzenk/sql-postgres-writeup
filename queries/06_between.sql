-- ============================================================================
-- BETWEEN: WERTEBEREICHE PRÜFEN (Kurzübersicht)
-- ============================================================================
-- spalte BETWEEN wert1 AND wert2 : Entspricht (spalte >= wert1 AND spalte <= wert2)
--                                  – beide Grenzen sind eingeschlossen.
-- Hinweis bei Zeitstempeln (TIMESTAMP): Ein Datum ohne Uhrzeit wie '2007-02-15'
--                                  steht für 00:00:00 dieses Tages.
-- ============================================================================

-- 12. Alle Zahlungen mit payment_date zwischen '2007-02-01' und '2007-02-15'
SELECT *
FROM payment
WHERE payment_date BETWEEN '2007-02-01' AND '2007-02-15';