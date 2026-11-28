select city_name, day_type,
count(trip_id) as  total_trips
 from fact_trips
 join dim_city
on fact_trips.city_id=dim_city.city_id
join dim_date
on fact_trips.date=dim_date.date
group by city_name,day_type
ORDER BY city_name, total_trips DESC;