with orders as (
    select * from {{ ref('int_orders_enriched') }}
),

final as (
    select
        -- Clés
        order_id,
        customer_id,
        product_id,

        -- Dates
        order_date,
        order_month,
        order_quarter,
        order_year,

        -- Statut
        status,
        case
            when status = 'completed' then true
            else false
        end                                         as is_completed,

        -- Dimensions client
        customer_name,
        customer_country,
        customer_city,
        customer_segment,

        -- Dimensions produit
        product_name,
        product_category,

        -- Facts numériques
        quantity        as order_quantity,
        unit_price      as order_unit_price,
        gross_amount    as order_gross_amount,
        total_cost      as order_total_cost,
        total_margin    as order_total_margin,
        round(total_margin / nullif(gross_amount, 0) * 100, 2) as order_margin_pct

    from orders
)

select * from final