-- ----------------------------------------------------------------------------
--  COUNT:
-- - COUNT(*)           : Zählt alle Zeilen einer Tabelle, inklusive NULL-Werten.
-- - COUNT(spaltenname) : Zählt nur Werte ungleich NULL in der angegebenen Spalte.
-- - COUNT(DISTINCT spalte): Zählt nur eindeutige Werte ohne Duplikate.
-- ----------------------------------------------------------------------------

-- 5. COUNT: Wie viele Zahlungen (Zeilen) gibt es insgesamt in 'payment'? (Ergebnis: 14596)
SELECT COUNT(*)
FROM payment;

-- 6. COUNT: Wie viele unterschiedliche Zahlungsbeträge (amount) gibt es in 'payment'? (Ergebnis: 19)
SELECT COUNT(DISTINCT amount)
FROM payment;