-- Write your query below
with sales_order_map as(
    select s.sales_id, s.name sales_person, o.order_id, c.name company
    from sales_person s left join orders o
    on s.sales_id = o.sales_id
    left join company c 
    on c.com_id = o.com_id
)
select name from sales_person
where sales_id not in (select distinct sales_id from sales_order_map
where company = 'CRIMSON')