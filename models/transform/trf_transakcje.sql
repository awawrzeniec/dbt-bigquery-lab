select
    transakcja_id,
    cast(pracownik_id as string) as pracownik_id,
    cast(data_transakcji as date) as data_transakcji,
    projekt,
    typ_transakcji,
    godziny,
    stawka_godzinowa,
    kwota,
    waluta
from {{ source('raw_parquet', 'raw_transakcje') }}