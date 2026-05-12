select 
    hotel_id,
    count(*) as total_completed,
    avg(total_price) as avg_revenue
from Bookings
where status = 'COMPLETED'
group by hotel_id
having count(*) >= 50
and avg(total_price) > 3000000;