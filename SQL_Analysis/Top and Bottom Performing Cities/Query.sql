-- Top 3 Cities by Total Trips
with cte as ((
    SELECT
        dc.city_name,
        COUNT(ft.trip_id) AS total_trips,
        'Top 3' AS city_category
    FROM trips_db.fact_trips AS ft
    JOIN trips_db.dim_city AS dc
        ON ft.city_id = dc.city_id
    GROUP BY dc.city_name
    ORDER BY total_trips DESC
    LIMIT 3
)

UNION ALL

-- Bottom 3 Cities by Total Trips
(
    SELECT
        dc.city_name,
        COUNT(ft.trip_id) AS total_trips,
        'Bottom 3' AS city_category
    FROM trips_db.fact_trips AS ft
    JOIN trips_db.dim_city AS dc
        ON ft.city_id = dc.city_id
    GROUP BY dc.city_name
    ORDER BY total_trips ASC
    LIMIT 3
)) 
select city_name, total_trips, city_category
 from cte
 order by total_trips desc