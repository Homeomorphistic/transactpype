with source as (

    select * from {{ source('legacy_budget', 'transactions') }}

),

staged as (

    select
        date                                        as transaction_date,
        account                                     as account_name,
        category                                    as category_name,
        type                                      as category_group,
        nullif(trim(note), '')                      as description,
        currency                                    as currency_code,
        cast(replace(amount, ',', '.') as decimal(18, 2))              as transaction_amount,
        cast(replace(ref_currency_amount, ',', '.') as decimal(18, 2)) as default_currency_amount,
        nullif(trim(label), '')                     as label,
        _loaded_at                                  as loaded_at
    from source

)

select * from staged