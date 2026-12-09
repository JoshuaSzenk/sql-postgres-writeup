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
-- BETWEEN : Prüft, ob ein Wert innerhalb eines Bereichs liegt (inklusive Grenzen).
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

-- ============================================================================
-- WHERE-KLAUSEL & BEDINGUNGEN (Kurzübersicht)
-- ============================================================================
-- Eine Bedingung (condition) ist ein logischer Ausdruck, der für jede Zeile
-- wahr (true) oder falsch (false) ergibt. WHERE wählt nur Zeilen aus, bei
-- denen die Bedingung wahr ist.
--
-- Vergleichsoperatoren:
--   =          : Gleich
--   <> / !=    : Ungleich
--   >          : Größer als
--   <          : Kleiner als
--   >=         : Größer oder gleich
--   <=         : Kleiner oder gleich
--
-- Weitere Operatoren:
--   BETWEEN    : Innerhalb eines Wertebereichs (inklusive Grenzen)
--   LIKE       : Mustervergleich mit Wildcards (% und _)
--   IN         : Passt auf einen beliebigen Wert aus einer Liste
--   IS NULL    : Prüft auf NULL-Werte
--
-- Logische Verknüpfungen:
--   AND        : Alle verknüpften Bedingungen müssen wahr sein
--   OR         : Mindestens eine Bedingung muss wahr sein
--   NOT        : Kehrt eine Bedingung um
-- ============================================================================

-- 7. Kunden mit Vornamen 'Mary' aus 'customer' filtern
SELECT *
FROM customer
WHERE first_name = 'Mary';

-- 8. Filme mit rental_rate > 4, replacement_cost >= 19.99 UND rating = 'R'
SELECT *
FROM film
WHERE rental_rate > 4
  AND replacement_cost >= 19.99
  AND rating = 'R';

-- 9. Filme mit rating 'R' ODER 'PG-13'
SELECT *
FROM film
WHERE rating = 'R'
   OR rating = 'PG-13';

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
