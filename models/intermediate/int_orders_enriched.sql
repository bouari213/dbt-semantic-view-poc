with orders as (
    select * from {{ ref('stg_orders') }}
),

customers as (
    select * from {{ ref('stg_customers') }}
),

products as (
    select * from {{ ref('stg_products') }}
),

enriched as (
    select
        -- Identifiants
        o.order_id,
        o.customer_id,
        o.product_id,

        -- Dates
        o.order_date,
        date_trunc('month', o.order_date)   as order_month,
        date_trunc('quarter', o.order_date) as order_quarter,
        year(o.order_date)                  as order_year,

        -- Commande
        o.quantity,
        o.unit_price,
        o.gross_amount,
        o.status,

        -- Informations client
        c.full_name                         as customer_name,
        c.email                             as customer_email,
        c.country                           as customer_country,
        c.city                              as customer_city,
        c.segment                           as customer_segment,
        c.signup_date                       as customer_signup_date,

        -- Informations produit
        p.product_name,
        p.category                          as product_category,
        p.cost_price,
        p.margin                            as product_margin,
        p.margin_pct                        as product_margin_pct,

        -- Métriques calculées
        o.quantity * p.cost_price           as total_cost,
        o.gross_amount - (o.quantity * p.cost_price) as total_margin

    from orders o
    left join customers c on o.customer_id = c.customer_id
    left join products p  on o.product_id  = p.product_id
)

select * from enriched