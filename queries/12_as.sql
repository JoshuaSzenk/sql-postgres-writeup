-- ============================================================================
-- AS: ALIASSE VERGEBEN (Kurzübersicht)
-- ============================================================================
-- AS vergibt temporäre, lesbare Namen (Aliasse) für Spalten, Berechnungen
-- oder Tabellen innerhalb einer Abfrage, um Ergebnisse verständlicher zu
-- machen.
--
-- Einsatzbereiche:
--   - Spalten im Ergebnis umbenennen (z. B. SELECT spalte AS neuer_name).
--   - Komplexe Berechnungen oder Aggregatfunktionen übersichtlich benennen.
--   - Tabellen bei Mehrfachverwendung (z. B. Self-Joins) unterscheiden.
--
-- Wichtige Regeln & Best Practices:
--   - Leerzeichen/Sonderzeichen im Alias in doppelte Anführungszeichen ("...")
--     setzen.
--   - Sprechende, konsistente Namen wählen (keine kryptischen Abkürzungen).
--   - In komplexen Abfragen übersichtlich und sparsam einsetzen.
-- ============================================================================

-- 1. Gesamtanzahl der Zahlungen (COUNT(amount)) aus 'payment' ermitteln und
--    die Ergebnisspalte als 'number_transactions' benennen
SELECT COUNT(amount) AS number_transactions
FROM payment;

-- 2. Gesamtsumme aller Zahlungen (SUM(amount)) je Kunde (customer_id) als
--    'total_spent' ausgeben, gefiltert auf Kunden mit mehr als 100 Gesamtumsatz
SELECT customer_id, SUM(amount) AS total_spent
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > 100;