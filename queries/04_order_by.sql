-- ============================================================================
-- ORDER BY: ERGEBNISSE SORTIEREN (Kurzübersicht)
-- ============================================================================
-- ORDER BY spalte [ASC|DESC] : Sortiert das Ergebnis nach einer oder mehreren
--                              Spalten (ASC = aufsteigend [Standard],
--                              DESC = absteigend).
-- Mehrere Spalten          : Bei gleichen Werten in der ersten Spalte wird
--                              nach der nächsten angegebenen Spalte sortiert.
-- ============================================================================

-- 10. Kunden nach Filiale (store_id) aufsteigend und innerhalb der Filiale
--     nach Vorname (first_name) absteigend sortiert ausgeben
SELECT store_id, first_name, last_name
FROM customer
ORDER BY store_id ASC, first_name DESC;