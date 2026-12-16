--INSTALL excel;
LOAD excel;

SET VARIABLE newest = (SELECT file FROM glob('data/*.xlsx') ORDER BY file DESC LIMIT 1);

CREATE TABLE IF NOT EXISTS raw_xlsx_wydatki AS 
    SELECT *
    FROM read_xlsx(getvariable('newest'),
        sheet = 'Wydatki', range = 'A2:K1000', header = TRUE, stop_at_empty = TRUE);

CREATE TABLE IF NOT EXISTS raw_xlsx_dochody AS 
    SELECT *
    FROM read_xlsx(getvariable('newest'),
        sheet = 'Dochody', range = 'A2:K1000', header = TRUE, stop_at_empty = TRUE);

CREATE TABLE IF NOT EXISTS raw_xlsx_przelewy AS 
    SELECT *
    FROM read_xlsx(getvariable('newest'),
        sheet = 'Przelewy', range = 'A2:H1000', header = TRUE, stop_at_empty = TRUE);
