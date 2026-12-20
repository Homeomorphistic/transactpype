COPY (
      SELECT *, now() AS _loaded_at
      FROM read_csv('landing/26_12_18_transactions.csv', header = true, delim = ',')
      )
TO ('raw/26_12_18_transactions.parquet') (FORMAT parquet);