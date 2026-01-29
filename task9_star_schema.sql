
-- DIMENSION TABLES
CREATE TABLE dim_customer (
  customer_id SERIAL PRIMARY KEY,
  customer_name TEXT UNIQUE
);

CREATE TABLE dim_product (
  product_id SERIAL PRIMARY KEY,
  product_name TEXT UNIQUE
);

CREATE TABLE dim_region (
  region_id SERIAL PRIMARY KEY,
  region_name TEXT UNIQUE
);

CREATE TABLE dim_date (
  date_id SERIAL PRIMARY KEY,
  order_date DATE UNIQUE
);

-- FACT TABLE
CREATE TABLE fact_sales (
  sales_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES dim_customer(customer_id),
  product_id INT REFERENCES dim_product(product_id),
  region_id INT REFERENCES dim_region(region_id),
  date_id INT REFERENCES dim_date(date_id),
  sales NUMERIC
);

-- INSERT DIMENSIONS
INSERT INTO dim_customer (customer_name)
SELECT DISTINCT Customer FROM staging_sales;

INSERT INTO dim_product (product_name)
SELECT DISTINCT Product FROM staging_sales;

INSERT INTO dim_region (region_name)
SELECT DISTINCT Region FROM staging_sales;

INSERT INTO dim_date (order_date)
SELECT DISTINCT OrderDate FROM staging_sales;

-- INSERT FACT
INSERT INTO fact_sales (customer_id, product_id, region_id, date_id, sales)
SELECT c.customer_id, p.product_id, r.region_id, d.date_id, s.Sales
FROM staging_sales s
JOIN dim_customer c ON s.Customer = c.customer_name
JOIN dim_product p ON s.Product = p.product_name
JOIN dim_region r ON s.Region = r.region_name
JOIN dim_date d ON s.OrderDate = d.order_date;

-- INDEXES
CREATE INDEX idx_fact_customer ON fact_sales(customer_id);
CREATE INDEX idx_fact_product ON fact_sales(product_id);
CREATE INDEX idx_fact_region ON fact_sales(region_id);
CREATE INDEX idx_fact_date ON fact_sales(date_id);
