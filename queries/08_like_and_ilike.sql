-- ============================================================================
-- LIKE & ILIKE: MUSTERVERGLEICH MIT WILDCARDS (Kurzübersicht)
-- ============================================================================
-- LIKE     : Sucht nach Textmustern (in PostgreSQL case-sensitive).
-- ILIKE    : Wie LIKE, aber ohne Beachtung von Groß-/Kleinschreibung.
-- NOT LIKE : Schließt passende Textmuster aus (analog NOT ILIKE).
--
-- Wildcards:
--   %      : 0, 1 oder beliebig viele Zeichen ('J%' = beginnt mit J,
--              '%er%' = enthält 'er').
--   _      : Genau ein beliebiges Zeichen ('_er%' = 2./3. Zeichen sind 'er').
-- ============================================================================

-- 14. Kunden, deren Vorname mit 'J' beginnt UND Nachname mit 'S' beginnt
SELECT *
FROM customer
WHERE first_name LIKE 'J%'
  AND last_name LIKE 'S%';

-- 15. Wie Aufgabe 14, aber mit ILIKE (Groß-/Kleinschreibung egal, hier 'j%' und 'S%')
SELECT *
FROM customer
WHERE first_name ILIKE 'j%'
  AND last_name ILIKE 'S%';

-- 16. Kunden, deren Vorname irgendwo 'er' enthält
SELECT *
FROM customer
WHERE first_name LIKE '%er%';

-- 17. Kunden, deren Vorname an 2. und 3. Stelle 'er' hat
SELECT *
FROM customer
WHERE first_name LIKE '_er%';

-- 18. Kunden, deren Vorname NICHT das Muster '_er_' erfüllt (2./3. Zeichen 'er',
--     danach genau ein Zeichen)
SELECT *
FROM customer
WHERE first_name NOT LIKE '_er_';