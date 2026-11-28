SELECT
    dc.city_name,
    ft.passenger_type,
    ROUND(AVG(ft.passenger_rating), 2) AS avg_passenger_rating,
    ROUND(AVG(ft.driver_rating), 2) AS avg_driver_rating
FROM trips_db.fact_trips AS ft
JOIN trips_db.dim_city AS dc
    ON ft.city_id = dc.city_id
GROUP BY
    dc.city_name,
    ft.passenger_type
ORDER BY
    dc.city_name,
    ft.passenger_type;