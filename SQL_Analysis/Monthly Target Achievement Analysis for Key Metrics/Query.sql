SELECT
    dc.city_name,mt.month,
    COUNT(ft.trip_id) AS actual_trips,
    mt.total_target_trips,
    concat( ROUND(
        COUNT(ft.trip_id) / mt.total_target_trips * 100,2),"%") AS achievement_percentage,
    CASE
        WHEN COUNT(ft.trip_id) >= mt.total_target_trips
        THEN 'Achieved'ELSE 'Not Achieved'
	END AS target_status

FROM targets_db.monthly_target_trips AS mt
JOIN trips_db.dim_city AS dc
    ON mt.city_id = dc.city_id
LEFT JOIN trips_db.fact_trips AS ft
    ON mt.city_id = ft.city_id
    AND mt.month = DATE_FORMAT(ft.date, '%Y-%m-01')

GROUP BY dc.city_name,mt.month,mt.total_target_trips
ORDER BY dc.city_name,mt.month;