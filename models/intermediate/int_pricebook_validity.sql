with pricebook as (

    select
        product_id,
        pb_date,
        price
    from {{ ref('stg_pricebook') }}

),

price_ranges as (

    select
        product_id,
        pb_date as valid_from,
        lead(pb_date) over (
            partition by product_id
            order by pb_date
        ) as next_pb_date,
        price
    from pricebook

)

select
    product_id,
    valid_from,
    coalesce(next_pb_date, date('2099-12-31')) as valid_to,
    price
from price_ranges