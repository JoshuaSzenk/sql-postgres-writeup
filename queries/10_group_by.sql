-- ============================================================================
-- GROUP BY: ZEILEN GRUPPIEREN (Kurzübersicht)
-- ============================================================================
-- GROUP BY fasst Zeilen anhand gemeinsamer Werte zu Gruppen zusammen, um
-- Aggregatfunktionen (SUM, COUNT, AVG, MIN, MAX) pro Kategorie anzuwenden.
--
-- Ablauf (Split - Apply - Combine):
--   1. Split  : Daten nach diskreten/kategorialen Spalten aufteilen.
--   2. Apply  : Aggregatfunktion auf jede Gruppe anwenden.
--   3. Combine: Ergebnisse als verdichtete Übersicht ausgeben.
--
-- Einsatz & Best Practices:
--   - Nutzen : Kennzahlen pro Kategorie, Segmentierung und Reports.
--   - Aufbau : Wenige, sinnvolle kategoriale Spalten wählen; bei Bedarf
--              mit ORDER BY sortieren und Gruppen mit HAVING filtern.
--
-- Häufige Fehler vermeiden:
--   - Fehlende Spalten  : Jede nicht-aggregierte SELECT-Spalte muss in GROUP BY.
--   - NULL-Werte        : Beeinflussen Gruppen/Aggregate (ggf. COALESCE nutzen).
--   - WHERE vs. HAVING  : WHERE filtert VOR dem Gruppieren, HAVING DANACH.
--   - Konsistenz        : Aggregationsebenen innerhalb der Query nicht mischen.
-- ============================================================================

-- 1. Gesamtsumme aller Zahlungen (amount) je Kunde (customer_id) berechnen,
--    absteigend sortiert nach der Gesamtsumme
SELECT customer_id, SUM(amount)
FROM payment
GROUP BY customer_id
ORDER BY SUM(amount) DESC;

-- 2. Gesamtsumme der Zahlungen je Kombination aus Kunde (customer_id) und
--    Mitarbeiter (staff_id) berechnen, aufsteigend sortiert nach der Summe
SELECT customer_id, staff_id, SUM(amount)
FROM payment
GROUP BY customer_id, staff_id
ORDER BY SUM(amount);

-- 3. Tagesumsätze berechnen, indem der Zeitstempel payment_date mit DATE(...)
--    auf den Tag verdichtet wird, aufsteigend sortiert nach der Tagessumme
SELECT DATE(payment_date), SUM(amount)
FROM payment
GROUP BY DATE(payment_date)
ORDER BY SUM(amount);

-- 4. Anzahl der Zahlungen (COUNT(amount)) je Kunde (customer_id) ermitteln,
--    aufsteigend sortiert nach der Anzahl
SELECT customer_id, COUNT(amount)
FROM payment
GROUP BY customer_id
ORDER BY COUNT(amount);