-- analysis
-- 1. Identifikasi 3 pelanggan teratas berdasarkan total nominal pesanan!
select 
	c.first_name, 
	c.last_name,
	sum(o.total_amount) as total_order_amount 
from customer c
join orders o on o.customer_id = c.customer_id
group by c.customer_id order by total_order_amount desc limit 3
;

-- 2. Temukan rata-rata nominal pesanan untuk setiap pelanggan!
select
	CONCAT(c.first_name,' ', c.last_name) as full_name,
	ROUND(AVG(o.total_amount),3) as avg_total_amount
from customer c 
join orders o on c.customer_id = o.customer_id
group by c.customer_id;

-- 3. Temukan semua karyawan yang telah menyelesaikan lebih dari 4 tiket support!
select
	CONCAT(e.first_name,' ', e.last_name) as full_name,
	COUNT(s.ticket_id)
from employee e
join support_tickets s on e.employee_id = s.employee_id
where s.status = 'resolved'
group by e.employee_id having COUNT(s.ticket_id) > 4

-- 4. Temukan semua produk yang belum pernah dipesan!
select
p.product_name
from products p
left join order_details od on od.product_id = p.product_id
where od.order_id is null

-- 5. Hitung total pendapatan yang dihasilkan dari penjualan produk!
select
sum(quantity*unit_price)
from order_details;

-- 6. Temukan harga rata-rata produk untuk setiap kategori dan temukan kategori dengan harga rata-rata lebih dari $500!
with avg_price as(
select 
	category, ROUND(avg(price)) as rerata
from products
group by category
)
select * from avg_price where rerata > 500;

-- 7. Temukan pelanggan yang t	elah membuat setidaknya satu pesanan dengan total jumlah lebih dari $1000!
select * from customer where customer_id in 
(select customer_id
from orders where total_amount >=1000);

