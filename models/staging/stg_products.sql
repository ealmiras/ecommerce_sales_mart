select
    cast(product_id as string) as product_id,
    trim(sku) as sku,
    trim(brand) as brand,
    trim(category) as category
from {{ source('raw', 'products') }}