with dates as (

    select order_date as date_day
    from {{ ref('stg_orders') }}

    union distinct

    select return_date as date_day
    from {{ ref('stg_returns') }}

)

select
    date_day,
    extract(year from date_day) as year,
    extract(month from date_day) as month,
    format_date('%Y-%m', date_day) as year_month,
    extract(isoweek from date_day) as iso_week
from dates