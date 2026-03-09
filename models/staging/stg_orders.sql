select
    cast(order_id as string) as order_id,
    cast(order_date as date) as order_date,
    cast(product_id as string) as product_id,
    lower(trim(customer_email)) as customer_email,
    lower(trim(sales_channel)) as sales_channel,
    cast(qty as int64) as qty,
    cast(gmv_eur as numeric) as gmv_eur,
    cast(disc_eur as numeric) as disc_eur,
    cast(markdown_eur as numeric) as markdown_eur,
    cast(tax_eur as numeric) as tax_eur,
    cast(shipping_eur as numeric) as shipping_eur,
    cast(whs_cost_eur as numeric) as whs_cost_eur
from {{ source('raw', 'orders') }}