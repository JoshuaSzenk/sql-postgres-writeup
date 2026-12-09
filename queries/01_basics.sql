-- ============================================================================
-- SQL-GRUNDLAGEN (Kurzübersicht)
-- ============================================================================
-- SELECT : Legt fest, welche Spalten aus einer Tabelle ausgegeben werden sollen
--          (* bedeutet: alle Spalten; mit AS lässt sich ein Alias vergeben).
-- FROM   : Gibt die Tabelle an, aus der die Daten gelesen werden.
-- DISTINCT: Entfernt doppelte Zeilen bzw. Kombinationen aus dem Ergebnis
--           (gibt jede eindeutige Ausprägung/Kombination nur einmal aus).
-- COUNT   : Aggregatfunktion, die die Anzahl der Zeilen zählt, die zu einer
--           Tabelle, einem Ergebnis oder einer Bedingung passen, und einen
--           einzelnen Zählwert zurückgibt.
-- WHERE  : Filtert Zeilen anhand einer oder mehrerer Bedingungen.
-- AND    : Verknüpft Bedingungen so, dass ALLE gleichzeitig wahr sein müssen.
-- OR     : Verknüpft Bedingungen so, dass MINDESTENS EINE wahr sein muss.
-- ORDER BY: Sortiert das Ergebnis (ASC = aufsteigend, DESC = absteigend).
-- LIMIT  : Begrenzt die Anzahl der zurückgegebenen Zeilen.
-- ============================================================================

-- 1. Erste Prüfung: Wie viele Filme sind insgesamt in der Tabelle 'film' gespeichert?
SELECT COUNT(*) AS anzahl_filme
FROM film;

-- 2. Alle Vor- und Nachnamen der Schauspieler aus 'actor'
SELECT first_name, last_name
FROM actor;

-- 3. Zahlungsdaten (payment_date) der Kunden aus 'payment' anzeigen
SELECT customer_id, amount, payment_date
FROM payment;

-- 4. Welche unterschiedlichen Erscheinungsjahre (release_year) gibt es in 'film'?
SELECT DISTINCT release_year
FROM film;

-- ----------------------------------------------------------------------------
--  COUNT:
-- - COUNT(*)           : Zählt alle Zeilen einer Tabelle, inklusive NULL-Werten.
-- - COUNT(spaltenname) : Zählt nur Werte ungleich NULL in der angegebenen Spalte.
-- - COUNT(DISTINCT spalte): Zählt nur eindeutige Werte ohne Duplikate.
-- ----------------------------------------------------------------------------

-- 5. Wie viele Zahlungen (Zeilen) gibt es insgesamt in 'payment'? (Ergebnis: 14596)
SELECT COUNT(*)
FROM payment;

-- 6. Wie viele unterschiedliche Zahlungsbeträge (amount) gibt es in 'payment'? (Ergebnis: 19)
SELECT COUNT(DISTINCT amount)
FROM payment;