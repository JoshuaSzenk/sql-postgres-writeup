# SQL & PostgreSQL Write-up

Notizen, Setup-Schritte und SQL-Abfragen zu meinem PostgreSQL-Tutorial mit der Beispieldatenbank `dvdrental`.

## Umgebung & Setup

- **Datenbank:** PostgreSQL 18.7
- **Port:** `5434` (da Port `5432` bereits belegt war)
- **Client:** pgAdmin 4
- **Beispieldatenbank:** `dvdrental` (wiederhergestellt aus `dvdrental.tar`)

## Gelöste Setup-Punkte

- Port-Konflikt auf `5432` umgangen, indem PostgreSQL 18.7 auf Port `5434` installiert und in pgAdmin 4 unter **Connection** entsprechend hinterlegt wurde.
- `dvdrental` als eigene Datenbank angelegt und per **Restore...** (`Custom or tar`) eingespielt.

## Tutorial-Notizen & SQL-Abfragen

### Erste Prüfung

```sql
SELECT COUNT(*) FROM film;
