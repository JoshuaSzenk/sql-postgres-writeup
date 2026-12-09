-- ============================================================================
-- AGGREGATE FUNCTIONS (Kurzübersicht)
-- ============================================================================
-- Aggregatfunktionen fassen mehrere Zeilen bzw. Gruppen zu einem einzigen
-- Ergebniswert zusammen (z. B. Summe, Durchschnitt, Anzahl, Min, Max).
-- Mit GROUP BY lassen sich diese Berechnungen pro Gruppe durchführen.
--
-- Wichtige Funktionen:
--   SUM(spalte)   : Summe einer numerischen Spalte
--   AVG(spalte)   : Durchschnittswert einer numerischen Spalte
--   COUNT(...)    : Anzahl der Zeilen / Werte
--   MIN(spalte)   : Kleinster Wert in einer Spalte
--   MAX(spalte)   : Größter Wert in einer Spalte
-- ============================================================================

-- 1. Höchste Wiederbeschaffungskosten (replacement_cost) aller Filme ermitteln
SELECT MAX(replacement_cost)
FROM film;

-- 2. Höchste und niedrigste Wiederbeschaffungskosten gleichzeitig ausgeben
SELECT MAX(replacement_cost), MIN(replacement_cost)
FROM film;

-- 3. Durchschnittliche Wiederbeschaffungskosten auf 3 Nachkommastellen runden
SELECT ROUND(AVG(replacement_cost), 3)
FROM film;