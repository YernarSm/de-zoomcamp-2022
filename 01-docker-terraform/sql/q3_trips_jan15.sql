-- Q3: trips started on 2021-01-15. Answer: 53024
-- Sargable half-open range (uses index) instead of tpep_pickup_datetime::date = ...
SELECT count(*)
FROM yellow_taxi_trips
WHERE tpep_pickup_datetime >= '2021-01-15'
  AND tpep_pickup_datetime <  '2021-01-16';
