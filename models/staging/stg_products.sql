with source as (
    select * from {{ ref('raw_products') }}
),

renamed as (
    select
        product_id                              as product_id,
        product_name                            as product_name,
        lower(category)                         as category,
        cast(unit_price as float)               as unit_price,
        cast(cost_price as float)               as cost_price,
        unit_price - cost_price                 as margin,
        round((unit_price - cost_price) 
            / unit_price * 100, 2)              as margin_pct
    from source
)

select * from renamed