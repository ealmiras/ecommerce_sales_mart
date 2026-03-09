select
    cast(pb_date as date) as pb_date,
    cast(product_id as string) as product_id,
    cast(price as numeric) as price
from {{ source('raw', 'pricebook') }}