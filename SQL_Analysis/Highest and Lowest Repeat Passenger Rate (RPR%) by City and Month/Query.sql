SELECT
    city_name,month,
    ROUND(
        repeat_passengers / total_passengers * 100,2) AS rpr_percentage
FROM fact_passenger_summary 
JOIN dim_city
    ON fact_passenger_summary.city_id = dim_city.city_id
ORDER BY rpr_percentage DESC;