-- ============================================================================
-- IN: GEGEN EINE WERTELISTE PRÜFEN (Kurzübersicht)
-- ============================================================================
-- spalte IN (w1, w2, ...) : Entspricht (spalte = w1 OR spalte = w2 OR ...).
-- NOT IN (...)            : Schließt alle angegebenen Werte aus.
-- ============================================================================

-- 13. Alle Zahlungen aus 'payment', deren Betrag (amount) 0.99, 1.98 oder
--     1.99 beträgt
SELECT *
FROM payment
WHERE amount IN ('0.99', '1.98', '1.99');

