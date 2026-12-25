with source as (

    select * from {{ source('legacy_budget', 'transactions') }}

),

staged as (

    select
        date                                        as transaction_date,
        account                                     as account_name,
        category                                    as category_name,
        type                                      as category_group,
        currency                                    as currency_code,
        cast(replace(amount, ',', '.') as decimal(18, 2))              as transaction_amount,
        cast(nullif(trim(replace(cast(ref_currency_amount as varchar), ',', '.')), 'NA')
            as decimal(18, 2))                                          as default_currency_amount,
        nullif(trim(note), '')                      as description,
        nullif(trim(label), '')                     as label,
        _loaded_at                                  as loaded_at
    from source

)

select * from staged