SELECT coalesce(z.zone,  'Unknown') AS pickup_zone,
       coalesce(z1.zone, 'Unknown') AS dropoff_zone,
       round(avg(t.total_amount), 2) AS avg_price,
       count(*)                      AS trips
FROM yellow_taxi_trips t
LEFT JOIN zones z  ON t.pu_location_id = z.location_id
LEFT JOIN zones z1 ON t.do_location_id = z1.location_id
GROUP BY 1, 2
ORDER BY 3 DESC
LIMIT 5;
