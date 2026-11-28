WITH monthly_trips AS (
    SELECT
        dc.city_name,
        dd.start_of_month,
        dd.month_name,
        COUNT(ft.trip_id) AS total_trips
    FROM trips_db.fact_trips AS ft
    JOIN trips_db.dim_city AS dc
        ON ft.city_id = dc.city_id
    JOIN trips_db.dim_date AS dd
        ON ft.date = dd.date
    GROUP BY
        dc.city_name,
        dd.start_of_month,
        dd.month_name
),

ranked_months AS (
    SELECT
        city_name,
        start_of_month,
        month_name,
        total_trips,

        RANK() OVER (
            PARTITION BY city_name
            ORDER BY total_trips DESC
        ) AS peak_rank,

        RANK() OVER (
            PARTITION BY city_name
            ORDER BY total_trips ASC
        ) AS low_rank

    FROM monthly_trips
)

SELECT
    city_name,
    month_name,
    total_trips,
    CASE
        WHEN peak_rank = 1 THEN 'Peak Demand'
        WHEN low_rank = 1 THEN 'Low Demand'
    END AS demand_type
FROM ranked_months
WHERE peak_rank = 1
   OR low_rank = 1
ORDER BY
    city_name,
    total_trips DESC;