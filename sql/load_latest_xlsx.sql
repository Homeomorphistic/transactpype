SET VARIABLE latest = (SELECT max(file) FROM glob('landing/*.xlsx'));
SET VARIABLE stem   = regexp_extract(getvariable('latest'), '([^/]+)\.xlsx$', 1);

COPY (
      SELECT *, now() AS _loaded_at
      FROM read_xlsx(getvariable('latest'),
        sheet = 'Wydatki', range = 'A2:K1000', header = TRUE, stop_at_empty = TRUE)
      )
TO ('raw/' || getvariable('stem') || '_expenses' || '.parquet') (FORMAT parquet);

COPY (
      SELECT *, now() AS _loaded_at
      FROM read_xlsx(getvariable('latest'),
            sheet = 'Dochody', range = 'A2:K1000', header = TRUE, stop_at_empty = TRUE)
      )
TO ('raw/' || getvariable('stem') || '_incomes' || '.parquet') (FORMAT parquet);

COPY (
      SELECT *, now() AS _loaded_at
      FROM read_xlsx(getvariable('latest'),
            sheet = 'Przelewy', range = 'A2:H1000', header = TRUE, stop_at_empty = TRUE)
      )
TO ('raw/' || getvariable('stem') || '_transfers' || '.parquet') (FORMAT parquet);