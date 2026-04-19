{{ config(materialized='semantic_view') }}

TABLES (
    orders    AS {{ ref('fct_orders') }}    PRIMARY KEY (order_id)
        COMMENT = 'Table de faits des commandes — une ligne par commande',
    customers AS {{ ref('dim_customers') }} PRIMARY KEY (customer_id)
        COMMENT = 'Dimension clients avec leurs informations et metriques agregees'
)

RELATIONSHIPS (
    orders_to_customers AS orders (customer_id) REFERENCES customers (customer_id)
)

DIMENSIONS (
    orders.order_date          AS order_date
        COMMENT = 'Date a laquelle la commande a ete passee',
    orders.order_year          AS order_year
        COMMENT = 'Annee de la commande',
    orders.status              AS status
        COMMENT = 'Statut de la commande : completed, cancelled ou pending',
    orders.product_category    AS product_category
        COMMENT = 'Categorie du produit commande : Footwear, Electronics, Sports, Accessories',
    orders.customer_segment    AS customer_segment
        COMMENT = 'Segment du client au moment de la commande : premium ou standard',
    orders.customer_country    AS customer_country
        COMMENT = 'Pays du client au moment de la commande',
    customers.full_name        AS full_name
        COMMENT = 'Nom complet du client (prenom + nom)',
    customers.cust_city        AS cust_city
        COMMENT = 'Ville de residence du client',
    customers.cust_segment     AS cust_segment
        COMMENT = 'Segment de fidelite du client : premium ou standard',
    customers.cust_country     AS cust_country
        COMMENT = 'Pays de residence du client',
    customers.cust_signup_date AS cust_signup_date
        COMMENT = 'Date a laquelle le client a cree son compte'
)

METRICS (
    orders.sv_total_revenue   AS SUM(orders.order_gross_amount)
        COMMENT = 'Chiffre affaires total — somme des montants bruts de toutes les commandes',
    orders.sv_total_margin    AS SUM(orders.order_total_margin)
        COMMENT = 'Marge totale — difference entre le chiffre affaires et le cout total',
    orders.sv_total_quantity  AS SUM(orders.order_quantity)
        COMMENT = 'Quantite totale d articles vendus sur toutes les commandes',
    orders.sv_avg_order_value AS AVG(orders.order_gross_amount)
        COMMENT = 'Valeur moyenne d une commande — indicateur cle de performance commerciale'
)

COMMENT = 'Semantic View Orders Analytics — analyse des ventes croisant commandes et clients. Utilisez cette vue pour analyser le chiffre affaires, la marge, les quantites et le panier moyen par categorie, segment, pays ou client.'