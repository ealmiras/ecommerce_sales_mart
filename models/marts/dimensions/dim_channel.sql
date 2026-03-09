select distinct
    sales_channel
from {{ ref('stg_orders') }}