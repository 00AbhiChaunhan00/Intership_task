SELECT
    city_name,trip_count,
    SUM(repeat_passenger_count) AS repeat_passengers
FROM dim_repeat_trip_distribution
JOIN dim_city
    ON dim_repeat_trip_distribution.city_id =dim_city.city_id
group by city_name, trip_count
ORDER BY city_name,repeat_passengers desc;