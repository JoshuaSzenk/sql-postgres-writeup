-- ============================================================================
-- SQL-GRUNDLAGEN (Kurzübersicht)
-- ============================================================================
-- SELECT : Legt fest, welche Spalten aus einer Tabelle ausgegeben werden sollen
--          (* bedeutet: alle Spalten; mit AS lässt sich ein Alias vergeben).
-- FROM   : Gibt die Tabelle an, aus der die Daten gelesen werden.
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
SELECT customer_id, payment_date
FROM payment;
