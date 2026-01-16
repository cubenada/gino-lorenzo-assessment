with
    source as (
        select *
        from {{ source('raw_sources', 'PIZZA_SALES') }}
    )

    , renamed as (
        select
            -- IDS
            cast(order_details_id as string) as order_detail_id
            , cast(order_id as string) as order_id
            , cast(customer_id as string) as customer_id
            , cast(pizza_id as string) as pizza_id
            -- INFORMATION
            , cast(pizza_category as string) as pizza_category
            , cast(pizza_name as string) as pizza_name
            , cast(pizza_size as string) as pizza_size
            , cast(pizza_ingredients as array) as pizza_ingredients
            -- VALUES
            , cast(quantity as int) as quantity
            , cast(unit_price as int) as unit_price
            , cast(total_price as int) as total_price
            -- DATES
            , cast(order_date as date) as order_date
            , cast(order_time as time) as order_time
            , {{ dbt.current_timestamp() }} as uploaded_at
        from source
    )

select *
from renamed
