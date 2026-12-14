COPY yellow_taxi_trips FROM '/data/yellow_tripdata_2021-01.csv' WITH (FORMAT csv, HEADER true);
COPY zones FROM '/data/taxi_zone_lookup.csv' WITH (FORMAT csv, HEADER true);
CREATE INDEX idx_pickup ON yellow_taxi_trips (tpep_pickup_datetime);
