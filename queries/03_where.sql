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