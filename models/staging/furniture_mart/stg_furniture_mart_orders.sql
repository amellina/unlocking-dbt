{{
  config(
    materialized='view'
  )
}}

select
  ord.OrderId,
  ord.CustomerId,
  initcap(ord.SalesPerson) as SalesPerson,
  cast(ord.OrderPlacedTimestamp as datetime) as OrderPlacedTimestamp,
  ord.OrderStatus,
  cast(ord.UpdatedAt as datetime) as UpdatedAt
from {{ ref('raw_orders') }} as ord