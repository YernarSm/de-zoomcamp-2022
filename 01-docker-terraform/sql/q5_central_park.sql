-- Q5: most popular drop-off zone for pickups in Central Park on 2021-01-14
SELECT coalesce(z.zone, 'Unknown') AS dropoff_zone,
       count(*)                    AS trips
FROM yellow_taxi_trips t
LEFT JOIN zones z ON z.location_id = t.do_location_id
WHERE t.pu_location_id = 43
  AND t.tpep_pickup_datetime >= '2021-01-14'
  AND t.tpep_pickup_datetime <  '2021-01-15'
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;
