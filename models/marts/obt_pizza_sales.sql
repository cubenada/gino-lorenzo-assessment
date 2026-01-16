with
    sales as (
        select *
        from {{ ref('stg_pizza_sales') }}
    )

    , customers as (
        select *
        from {{ ref('stg_customers') }}
    )

    , joined as (
        select
            -- IDS
            {{ dbt_utils.generate_surrogate_key(['sales.order_detail_id']) }} as sales_sk
            , sales.order_detail_id
            , sales.order_id
            , customers.customer_id
            , sales.pizza_id
            -- INFORMATION-SALES
            , sales.pizza_category
            , sales.pizza_name
            , sales.pizza_size
            , sales.pizza_ingredients
            -- INFORMATION-CUSTOMERS
            , customers.full_name
            , customers.gender
            , customers.name_suffix
            , date_part('year', current_date) - date_part('year', customers.birth_date) as customer_age
            -- VALUES
            , sales.quantity
            , sales.unit_price
            , sales.total_price
            -- DATES
            , customers.birth_date as customer_birth_date
            , sales.order_date
            , sales.order_time
            , sales.uploaded_at
        from sales
        left join customers on sales.customer_id = customers.customer_id
    )

select *
from joined
