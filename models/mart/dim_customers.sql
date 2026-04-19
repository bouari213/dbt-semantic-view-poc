with customers as (
    select * from {{ ref('stg_customers') }}
),

orders_summary as (
    select
        customer_id,
        count(order_id)                             as cust_nb_orders,
        sum(gross_amount)                           as cust_total_revenue,
        sum(case when status = 'completed'
            then gross_amount else 0 end)           as cust_completed_revenue,
        min(order_date)                             as cust_first_order_date,
        max(order_date)                             as cust_last_order_date
    from {{ ref('int_orders_enriched') }}
    group by customer_id
),

final as (
    select
        -- Identité
        c.customer_id,
        c.first_name,
        c.last_name,
        c.full_name,
        c.email,

        -- Localisation
        c.country       as cust_country,
        c.city          as cust_city,

        -- Segmentation
        c.segment       as cust_segment,
        c.signup_date   as cust_signup_date,

        -- Métriques agrégées préfixées cust_
        coalesce(o.cust_nb_orders, 0)           as cust_nb_orders,
        coalesce(o.cust_total_revenue, 0)       as cust_total_revenue,
        coalesce(o.cust_completed_revenue, 0)   as cust_completed_revenue,
        o.cust_first_order_date,
        o.cust_last_order_date,
        datediff('day',
            o.cust_last_order_date,
            current_date())                     as cust_days_since_last_order

    from customers c
    left join orders_summary o on c.customer_id = o.customer_id
)

select * from final