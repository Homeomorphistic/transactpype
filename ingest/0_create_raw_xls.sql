--INSTALL excel;
LOAD excel;

CREATE TABLE IF NOT EXISTS raw_xlsx_wydatki AS 
    SELECT *
    FROM read_xlsx('data/2026_11_01_13_19_37_536642.xlsx',
        sheet = 'Wydatki', range = 'A2:K1000', header = TRUE, stop_at_empty = TRUE);

CREATE TABLE IF NOT EXISTS raw_xlsx_dochody AS 
    SELECT *
    FROM read_xlsx('data/2026_11_01_13_19_37_536642.xlsx',
        sheet = 'Dochody', range = 'A2:K1000', header = TRUE, stop_at_empty = TRUE);

CREATE TABLE IF NOT EXISTS raw_xlsx_przelewy AS 
    SELECT *
    FROM read_xlsx('data/2026_11_01_13_19_37_536642.xlsx',
        sheet = 'Przelewy', range = 'A2:H1000', header = TRUE, stop_at_empty = TRUE);
