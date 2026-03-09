{{ config(
    materialized='incremental',
    unique_key='order_line_key'
) }}

with orders as (

    select
        to_hex(md5(concat(order_id, '-', product_id, '-', cast(order_date as string), '-O'))) as order_line_key,
        order_id,
        order_date as transaction_date,
        product_id,
        customer_email,
        sales_channel,
        'O' as row_type,
        qty as net_qty,
        (gmv_eur - disc_eur - markdown_eur) as net_revenue,
        tax_eur,
        shipping_eur,
        whs_cost_eur,
        (gmv_eur - disc_eur - markdown_eur - whs_cost_eur) as margin_eur
    from {{ ref('stg_orders') }}

),

returns as (

    select
        to_hex(md5(concat(order_id, '-', product_id, '-', cast(return_date as string), '-R'))) as order_line_key,
        order_id,
        return_date as transaction_date,
        product_id,
        customer_email,
        sales_channel,
        'R' as row_type,
        -returned_qty as net_qty,
        -rmv_eur as net_revenue,
        cast(null as numeric) as tax_eur,
        cast(null as numeric) as shipping_eur,
        cast(null as numeric) as whs_cost_eur,
        -rmv_eur as margin_eur
    from {{ ref('stg_returns') }}

),

transactions as (

    select * from orders
    union all
    select * from returns

),

transactions_with_price as (

    select
        t.*,
        p.price as pricebook_price
    from transactions t
    left join {{ ref('int_pricebook_validity') }} p
        on t.product_id = p.product_id
       and t.transaction_date >= p.valid_from
       and t.transaction_date < p.valid_to

)

select *
from transactions_with_price
where transaction_date >= (
    select max(transaction_date)
    from {{ this }}
)