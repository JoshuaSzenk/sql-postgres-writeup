-- ============================================================================
-- HAVING: GRUPPIERTE ERGEBNISSE FILTERN (Kurzübersicht)
-- ============================================================================
-- HAVING filtert Gruppen NACH GROUP BY und Aggregation anhand von
-- Aggregatwerten (z. B. COUNT, SUM, AVG) – steht im Query nach GROUP BY.
--
-- WHERE vs. HAVING:
--   - WHERE  : Filtert Einzelzeilen VOR dem Gruppieren (keine Aggregate).
--   - HAVING : Filtert Gruppen NACH dem Gruppieren (für Aggregatbedingungen).
--
-- Praxis & Hinweise:
--   - Für Bedingungen wie "Anzahl > 10" oder "Durchschnitt > 50000".
--   - Schlank halten; bei großen Datenmengen auf Performance achten und
--     nicht unnötig verkomplizieren.
-- ============================================================================

-- 1. Kunden (customer_id) aus 'payment', deren Gesamtzahlungsbetrag
--    (SUM(amount)) über 100 liegt
SELECT customer_id, SUM(amount)
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > 100;

-- 2. Filialen (store_id) aus 'customer', die mehr als 300 Kunden
--    (COUNT(customer_id)) haben
SELECT store_id, COUNT(customer_id)
FROM customer
GROUP BY store_id
HAVING COUNT(customer_id) > 300;