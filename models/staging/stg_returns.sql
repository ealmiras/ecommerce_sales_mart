select
    cast(order_id as string) as order_id,
    cast(return_date as date) as return_date,
    cast(product_id as string) as product_id,
    lower(trim(customer_email)) as customer_email,
    lower(trim(sales_channel)) as sales_channel,
    cast(returned_qty as int64) as returned_qty,
    cast(rmv_eur as numeric) as rmv_eur
from {{ source('raw', 'returns') }}