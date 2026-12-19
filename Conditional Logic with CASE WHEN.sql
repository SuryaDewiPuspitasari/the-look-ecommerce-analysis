SELECT order_id, status,
CASE
  WHEN status = 'Complete'THEN 'Selesai'
  WHEN status = 'Shipped'THEN 'Dikirim'
  WHEN status = 'Processing'THEN 'Diproses'
  WHEN status = 'Cancelled'THEN 'Dibatalkan'
  WHEN status = 'Returned'THEN 'Dikembalikan'
  ELSE'Status lain'
END AS status_category
FROM`bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT order_id, num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
    ELSE 'Banyak'
  END AS item_category
  FROM`bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT order_id,status,num_of_item,
  CASE
    WHEN status ='Complete'
    AND num_of_item >= 3 THEN 'Complete - Banyak Item'
    WHEN status ='Complete'
    THEN 'Complete - Sedikit Item'
    ELSE 'Status Lain'
  END AS order_category
  FROM`bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT order_id,status,
  CASE
    WHEN status ='Complete'
      OR status ='Shipped'
    THEN 'Order Selesai/Dikirim'
    WHEN status = 'Cancelled'
      OR status = 'Returned'
    THEN 'Order Bermasalah'
    ELSE 'Dalam Proses'
  END AS order_category
FROM`bigquery-public-data.thelook_ecommerce.orders`;

SELECT
  order_id,
  status,
  CASE
    WHEN status = 'Complete' OR status = 'Shipped'
      THEN 'Order Selesai/Dikirim'
    WHEN status = 'Cancelled' OR status = 'Returned'
      THEN 'Order Bermasalah'
    ELSE 'Dalam Proses'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;
SELECT
  order_id,
  status,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit & Complete'
    WHEN num_of_item <= 4 THEN 'Sedang & Complete'
    ELSE 'Banyak & Complete'
  END AS item_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'
LIMIT 10;
SELECT
  order_id,
  status,
  CASE
    WHEN status = 'Complete' OR status = 'Shipped'
      THEN 'Order Selesai/Dikirim'
    WHEN status = 'Cancelled' OR status = 'Returned'
      THEN 'Order Bermasalah'
    ELSE 'Dalam Proses'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT o.order_id, o.status, u.first_name, u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders`o
INNER JOIN`bigquery-public-data.thelook_ecommerce.users`u
ON o.user_id = u.id
LIMIT 10;