-- ============================================================================
-- SQL-GRUNDLAGEN (Kurzübersicht)
-- ============================================================================
-- SELECT : Legt fest, welche Spalten aus einer Tabelle ausgegeben werden sollen
--          (* bedeutet: alle Spalten; mit AS lässt sich ein Alias vergeben).
-- FROM   : Gibt die Tabelle an, aus der die Daten gelesen werden.
-- AND    : Verknüpft Bedingungen so, dass ALLE gleichzeitig wahr sein müssen.
-- OR     : Verknüpft Bedingungen so, dass MINDESTENS EINE wahr sein muss.
-- DISTINCT: Entfernt doppelte Zeilen bzw. Kombinationen aus dem Ergebnis
--           (gibt jede eindeutige Ausprägung/Kombination nur einmal aus).
-- COUNT   : Aggregatfunktion, die die Anzahl der Zeilen zählt, die zu einer
--           Tabelle, einem Ergebnis oder einer Bedingung passen, und einen
--           einzelnen Zählwert zurückgibt.
-- WHERE  : Filtert Zeilen anhand einer oder mehrerer Bedingungen.
-- ORDER BY: Sortiert das Ergebnis (ASC = aufsteigend, DESC = absteigend).
-- LIMIT  : Begrenzt die Anzahl der zurückgegebenen Zeilen.
-- BETWEEN : Prüft, ob ein Wert innerhalb eines Bereichs liegt (inklusive Grenzen).
-- IN      : Prüft, ob ein Wert in einer festen Liste von Werten enthalten ist
--           (Kurzform für mehrere verknüpfte OR-Bedingungen).
-- LIKE    : Mustervergleich für Text mit Wildcards (% = beliebig viele Zeichen,
--           _ = genau ein Zeichen) – in PostgreSQL Groß-/Kleinschreibung-sensitiv.
-- ILIKE   : Wie LIKE, aber in PostgreSQL ohne Beachtung von Groß-/Kleinschreibung
--           (case-insensitive).
-- ============================================================================

-- 1. SELECT & FROM: Welche Filme sind in der Tabelle 'film' gespeichert?
SELECT * anzahl_filme
FROM film;

-- 2. SELECT & FROM: Alle Vor- und Nachnamen der Schauspieler aus 'actor'
SELECT first_name, last_name
FROM actor;

-- 3. SELECT & FROM: Zahlungsdaten (payment_date) der Kunden aus 'payment' anzeigen
SELECT customer_id, amount, payment_date
FROM payment;

-- 4. DISTINCT: Welche unterschiedlichen Erscheinungsjahre (release_year) gibt es in 'film'?
SELECT DISTINCT release_year
FROM film;
