with source as (
    select * from {{ ref('raw_customers') }}
),

renamed as (
    select
        customer_id                         as customer_id,
        first_name                          as first_name,
        last_name                           as last_name,
        first_name || ' ' || last_name      as full_name,
        lower(email)                        as email,
        country                             as country,
        city                                as city,
        cast(signup_date as date)           as signup_date,
        lower(segment)                      as segment
    from source
)

select * from renamed