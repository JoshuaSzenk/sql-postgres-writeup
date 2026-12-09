-- ============================================================================
-- LIMIT: ERGEBNISZEILEN BEGRENZEN (Kurzübersicht)
-- ============================================================================
-- LIMIT n : Gibt maximal n Zeilen aus (steht meist am Ende nach WHERE /
--           ORDER BY). Sinnvoll in Kombination mit ORDER BY für Top- oder
--           erste/letzte Einträge sowie zur schnellen Datenvorschau.
-- ============================================================================

-- 11. Die ersten 10 Zahlungen mit Betrag ungleich 0 (amount != 0),
--     sortiert nach Zahlungsdatum (payment_date)
SELECT *
FROM payment
WHERE amount != 0
ORDER BY payment_date
LIMIT 10;