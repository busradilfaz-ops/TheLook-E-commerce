
--PRİMARY KEY BENZERSİZLİK SORGULARI

SELECT
'orders' as table_name,
 COUNT(*) as total_records,
 count(distinct order_id) as unique_records
from `adroit-cortex-511517-b2`.theLook_eCommerce.orders

union all

SELECT 
'products' as table_name,
 COUNT(*) as total_records,
 count(distinct id) as unique_records
from `adroit-cortex-511517-b2`.theLook_eCommerce.products

union all

SELECT 
'inventory_id' as table_name,
 COUNT(*) as total_records,
 count(distinct id) as unique_records
from `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items

union all

SELECT 
'id' as table_name,
 COUNT(*) as total_records,
 count(distinct id) as unique_records
from `adroit-cortex-511517-b2`.theLook_eCommerce.order_items;

-- ID ler benzersiz

--- NULL KONTROLLERİ
  --1. ORDERS TABLOSU NULL KONTROLÜ

SELECT
    'order_id' AS column_name,
    COUNT(*) as nb_nulls    
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where order_id is null

union all

SELECT
    'user_id' AS column_name,
    COUNT(*) as nb_nulls    
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where user_id is null

union all

select
'status',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where status is null

union all

select
'gender',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where gender is null

union all

select
'created_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where created_at is null

union all

select
'returned_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where returned_at is null

union all

select
'shipped_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where shipped_at is null

union all

select
'delivered_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where delivered_at is null

union all

select
'num_of_item',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.orders
Where num_of_item is null;



--ORDERS TABLOSUNDA NULL OLAN DEĞERLER returned_at	(112414),	shipped_at	(43902),delivered_at	(81014)


--2.. PRODUCTS TABLOSU NULL KONTROLÜ

SELECT
    'id' AS column_name,
    COUNT(*) as nb_nulls    
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.products
Where id is null

union all

SELECT
    'cost' AS column_name,
    COUNT(*) as nb_nulls    
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.products
Where cost is null

union all

select
'category',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.products
Where category is null

union all

select
'name',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.products
Where name is null

union all

select
'brand',
count(*),
FROM`adroit-cortex-511517-b2`.theLook_eCommerce.products
Where brand is null

union all

select
'retail_price',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.products
Where retail_price is null

union all

select
'department',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.products
Where department is null

union all

select
'sku',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.products
Where sku is null;

-- Products Tablosunda 24 adet Brand name ve 2 adet Product name null döndü, ilerleyen analizlerde bu bull değerleri filtrelememiz gerekebilir.

--3. ORDER İTEMS TABLOSU NULL KONTROLÜ

SELECT
'id' as column_name,
count(*) as nb_nulls
from `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
where id is null

union all

SELECT
    'order_id' AS column_name,
    COUNT(*) as nb_nulls    
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where order_id is null

union all

SELECT
    'user_id' AS column_name,
    COUNT(*) as nb_nulls    
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where user_id is null

union all

SELECT
    'product_id' AS column_name,
    COUNT(*) as nb_nulls    
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where product_id is null

union all

select
'inventory_item_id',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where inventory_item_id is null

union all

select
'status',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where status is null

union all

select
'created_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where created_at is null

union all

select
'returned_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where returned_at is null

union all

select
'shipped_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where shipped_at is null

union all

select
'delivered_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where delivered_at is null

union all

select
'sale_price',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.order_items
Where sale_price is null;

    -- Order items tablosundaki null değerler : returned_at	(163.365),shipped_at	(63.593),delivered_at	(117.521)

 --4. INVENTORY ITEMS TABLOSU NULL KONTROLÜ

SELECT
'id' as column_name,
count(*) as nb_nulls
from `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
where id is null

union all

SELECT
    'product_id' AS column_name,
    COUNT(*) as nb_nulls    
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where product_id is null

union all

select
'sold_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where sold_at is null

union all

select
'cost',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where cost is null

union all

select
'created_at',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where created_at is null

union all

select
'product_category',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where product_category is null

union all

select
'product_name',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where product_name is null

union all

select
'product_brand',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where product_brand is null

union all

select
'product_retail_price',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where product_retail_price is null

union all

SELECT
'product_department',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where product_department is null

union all

SELECT
'product_sku',
count(*),
FROM `adroit-cortex-511517-b2`.theLook_eCommerce.inventory_items
Where product_sku is null;

--Inventory Tablosundaki null değer :  sold_at	(308.811)



