SELECT order_id, status,
CASE
  WHEN status = 'Complete'THEN 'Selesai'
  WHEN status = 'Shipped'THEN 'Dikirim'
  WHEN status = 'Processing'THEN 'Diproses'
  WHEN status = 'Cancelled'THEN 'Dibatalkan'
  WHEN status = 'Returned'THEN 'Dikembalikan'
  ELSE'Status lain'
END CASE
FROM`bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;