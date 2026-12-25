with source as (

    select * from {{ source('mobile_app', 'expenses') }}

),

staged as (

    select
        "Data i godzina"                                        as transaction_date,
        "Konto"                                                 as account_name,
        "Kategoria"                                             as category_name,
        nullif(trim("Waluta konta"), '')                        as currency_code,
        cast("Kwota w walucie konta" as decimal(18, 2))         as transaction_amount,
        cast("Kwota w walucie domyślnej" as decimal(18, 2))     as default_currency_amount,
        nullif(trim("Komentarz"), '')                           as description,
        nullif(trim("Etykietki"), '')                           as label,
        "_loaded_at"                                            as loaded_at
    from source

)

select * from staged
