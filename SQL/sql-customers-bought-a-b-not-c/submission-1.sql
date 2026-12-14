-- Write your query below
with bought_a_b as(
    select customer_id from orders where product_name = 'A'
    intersect 
    select customer_id from orders where product_name = 'B'
)
select ab.customer_id, c.customer_name from bought_a_b ab
join customers c on ab.customer_id = c.customer_id
where ab.customer_id not in (select customer_id from orders where product_name = 'C')
order by c.customer_name