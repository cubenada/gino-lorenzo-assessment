with
    source as (
        select *
        from {{ source('raw_sources', 'CUSTOMERS') }}
    )

    , renamed as (
        select
            -- IDS
            cast(ID as string) as customer_id
            -- INFORMATION
            , cast(FIRSTNAME as string) as first_Name
            , cast(LASTNAME as string) as last_name
            , concat(
                cast(FIRSTNAME as string)
                , ' '
                , cast(LASTNAME as string)
            ) as full_name
            , cast(GENDER as string) as gender
            , cast(NAMESUFFIX as string) as name_suffix
            -- DATES
            , case
                  when upper(trim(DOB)) in ('', 'NULL') then null
                  else try_to_timestamp_ntz(DOB)
              end as birth_date
            , {{ dbt.current_timestamp() }} as uploaded_at
        from source
    )

select *
from renamed
