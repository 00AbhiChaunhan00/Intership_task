SELECT
    dc.city_name,
    SUM(ft.fare_amount) / COUNT(ft.trip_id) AS avg_fare_per_trip
FROM trips_db.fact_trips AS ft
JOIN trips_db.dim_city AS dc
    ON ft.city_id = dc.city_id
GROUP BY dc.city_name
ORDER BY avg_fare_per_trip DESC;