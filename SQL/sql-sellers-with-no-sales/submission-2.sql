-- Write your query below
/*with sellers_id as(
    select distinct seller_id 
    from orders 
    where seller_id not in (
        select distinct seller_id from orders 
        where extract(year from sale_date) = '2020'
    )
)
select s.seller_name from seller s
join sellers_id i on s.seller_id = i.seller_id
order by seller_name; */

with sales_data as(
    select s.seller_id, 
    extract(year from o.sale_date) sales_year
    from seller s left join orders o 
    on s.seller_id = o.seller_id
),
filtered_sales as(
    select distinct seller_id
    from sales_data
    where seller_id not in 
    (select distinct seller_id from sales_data 
    where sales_year = '2020')
)
select s.seller_name from seller s
join filtered_sales f
on f.seller_id = s.seller_id
order by seller_name;
