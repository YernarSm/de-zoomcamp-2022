-- Q4: day with the largest tip in January. Answer: 2021-01-20 (1140.44)
SELECT tpep_pickup_datetime::date AS day,
       max(tip_amount)            AS max_tip
FROM yellow_taxi_trips
GROUP BY 1
ORDER BY max_tip DESC
LIMIT 5;
