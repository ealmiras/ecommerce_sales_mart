select distinct
    product_id,
    sku,
    brand,
    category
from {{ ref('stg_products') }}