#ANALISIS PRODUK
select 
name,
category,
department,
brand,
retail_price
from bigquery-public-data.thelook_ecommerce.products
limit 20;


#IDENTIFIKASI PRODUK PREMIUM
select 
name,
category,
brand,
retail_price
from bigquery-public-data.thelook_ecommerce.products
where retail_price > 100
order by retail_price desc;


#EVALUASI KATEGORI PRODUCT
select count (*) as total_product,Category
from bigquery-public-data.thelook_ecommerce.products
group by category
order by total_product desc;


#mengenal pelanggan dan pesanan
select o.order_id,
o.status,
o.created_at,
u.first_name,
u.last_name
from bigquery-public-data.thelook_ecommerce.orders as o
inner join bigquery-public-data.thelook_ecommerce.users as u
on o.user_id = u.id;


#analisis penjualan per kategori
select 
p.Category,
sum (ot.sale_price) as total_nilai_penjualan
from bigquery-public-data.thelook_ecommerce.order_items as ot
inner join bigquery-public-data.thelook_ecommerce.products as p
on ot.product_id = p.id
group by category
order by total_nilai_penjualan desc;
