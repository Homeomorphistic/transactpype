with source as (

    select * from {{ source('mobile_app', 'transfers') }}

),

staged as (

    select
        "Data i godzina"                                        as transaction_date,
        nullif(trim("Wychodzące"), '')                          as from_account_name,
        nullif(trim("Przychodzące"), '')                        as to_account_name,
        cast("Kwota w walucie wychodzącej" as decimal(18, 2))   as outgoing_amount,
        nullif(trim("Waluta wychodząca"), '')                   as outgoing_currency_code,
        cast(nullif(trim("Waluta w kwocie przychodzącej"), '')
            as decimal(18, 2))                                  as incoming_amount,
        nullif(trim("Waluta przychodząca"), '')                 as incoming_currency_code,
        nullif(trim("Komentarz"), '')                           as description,
        "_loaded_at"                                            as loaded_at
    from source

)

select * from staged
