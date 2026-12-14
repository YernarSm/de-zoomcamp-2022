CREATE TABLE yellow_taxi_trips (
  vendor_id int, tpep_pickup_datetime timestamp, tpep_dropoff_datetime timestamp,
  passenger_count int, trip_distance numeric, ratecode_id int, store_and_fwd_flag text,
  pu_location_id int, do_location_id int, payment_type int,
  fare_amount numeric, extra numeric, mta_tax numeric, tip_amount numeric,
  tolls_amount numeric, improvement_surcharge numeric, total_amount numeric,
  congestion_surcharge numeric
);
CREATE TABLE zones (location_id int PRIMARY KEY, borough text, zone text, service_zone text);
