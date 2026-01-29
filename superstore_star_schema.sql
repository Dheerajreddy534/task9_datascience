
-- SUPERSTORE STAR SCHEMA

CREATE TABLE dim_customer (
  customer_id SERIAL PRIMARY KEY,
  customer_name TEXT UNIQUE,
  segment TEXT
);

CREATE TABLE dim_product (
  product_id SERIAL PRIMARY KEY,
  product_name TEXT UNIQUE,
  category TEXT,
  sub_category TEXT
);

CREATE TABLE dim_region (
  region_id SERIAL PRIMARY KEY,
  region_name TEXT UNIQUE,
  country TEXT,
  state TEXT
);

CREATE TABLE dim_date (
  date_id SERIAL PRIMARY KEY,
  order_date DATE UNIQUE,
  year INT
);

CREATE TABLE fact_sales (
  sales_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES dim_customer(customer_id),
  product_id INT REFERENCES dim_product(product_id),
  region_id INT REFERENCES dim_region(region_id),
  date_id INT REFERENCES dim_date(date_id),
  sales NUMERIC,
  profit NUMERIC,
  quantity INT
);
