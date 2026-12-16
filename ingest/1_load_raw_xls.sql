--INSTALL excel;
LOAD excel;

SET VARIABLE newest = (SELECT file FROM glob('data/*.xlsx') ORDER BY file DESC LIMIT 1);

INSERT INTO raw_xlsx_wydatki
    SELECT *
    FROM read_xlsx(getvariable('newest'),
        sheet = 'Wydatki', range = 'A2:K1000', header = TRUE, stop_at_empty = TRUE);

INSERT INTO raw_xlsx_dochody
    SELECT *
    FROM read_xlsx(getvariable('newest'),
        sheet = 'Dochody', range = 'A2:K1000', header = TRUE, stop_at_empty = TRUE);

INSERT INTO raw_xlsx_przelewy
    SELECT *
    FROM read_xlsx(getvariable('newest'),
        sheet = 'Przelewy', range = 'A2:H1000', header = TRUE, stop_at_empty = TRUE);
