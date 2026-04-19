with source as (
    select * from {{ ref('raw_orders') }}
),

renamed as (
    select
        order_id                            as order_id,
        customer_id                         as customer_id,
        product_id                          as product_id,
        cast(order_date as date)            as order_date,
        quantity                            as quantity,
        cast(unit_price as float)           as unit_price,
        quantity * unit_price               as gross_amount,
        lower(status)                       as status
    from source
)

select * from renamed