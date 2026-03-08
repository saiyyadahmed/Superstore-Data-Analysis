CREATE TABLE sample(
    "Row ID" SERIAL PRIMARY KEY,
    "Order ID" VARCHAR(50) NOT NULL,
    "Order Date" DATE NOT NULL,
    "Ship Date" DATE NOT NULL,
    "Ship Mode" VARCHAR(50),
    "Customer ID" VARCHAR(50) NOT NULL,
    "Customer Name" VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    "Postal Code" VARCHAR(20),
    region VARCHAR(50),
    "Product ID" VARCHAR(50) NOT NULL,
    category VARCHAR(50),
    "Sub-Category" VARCHAR(100),
    "Product Name" VARCHAR(255),
    sales NUMERIC(10, 2),
    quantity INTEGER,
    discount NUMERIC(5, 4),
    profit NUMERIC(10, 2)
);

-- Import Data into sample Table
COPY sample (
    "Row ID",
    "Order ID",
    "Order Date",
    "Ship Date",
    "Ship Mode",
    "Customer ID",
    "Customer Name",
    Segment,
    Country,
    City,
    State,
    "Postal Code",
    Region,
    "Product ID",
    Category,
    "Sub-Category",
    "Product Name",
    Sales,
    Quantity,
    Discount,
    Profit
)
FROM 'D:\DATASETS\Sample - Superstore.csv'
CSV HEADER ENCODING 'latin1';


SELECT * FROM sample;

-- Add the three new columns to the table
ALTER TABLE sample
ADD COLUMN year INTEGER,
ADD COLUMN month INTEGER,
ADD COLUMN week INTEGER;

-- Populate the new columns based on "Order Date"
UPDATE sample
SET 
    year = EXTRACT(YEAR FROM "Order Date"),
    month = EXTRACT(MONTH FROM "Order Date"),
    week = EXTRACT(WEEK FROM "Order Date");

SELECT * FROM sample;


-- Sum sales by year and month (recommended for context)
SELECT 
    year,
    month,
    SUM(Sales) AS total_sales,
    COUNT(*) AS order_count
FROM sample
GROUP BY year, month
ORDER BY year, month;

-- Or just by month (across all years)
-- SELECT month, SUM(Sales) AS total_sales FROM sample GROUP BY month ORDER BY month;


-- Sum sales by category (with order count for context)
SELECT 
    Category,
    SUM(Sales) AS total_sales,
    COUNT(*) AS order_count
FROM sample
GROUP BY Category
ORDER BY total_sales DESC;


-- Sum sales by sub-category (with order count for context)
SELECT 
    "Sub-Category",
    SUM(Sales) AS total_sales,
    COUNT(*) AS order_count
FROM sample
GROUP BY "Sub-Category"
ORDER BY total_sales DESC;

-- Sum sales by region (with order count for context)
SELECT 
    Region,
    SUM(Sales) AS total_sales,
    COUNT(*) AS order_count
FROM sample
GROUP BY Region
ORDER BY total_sales DESC;


-- Sum profit by region (with order count for context)
SELECT 
    Region,
    SUM(Profit) AS total_profit,
    COUNT(*) AS order_count
FROM sample
GROUP BY Region
ORDER BY total_profit DESC;
SELECT 
    Segment,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    COUNT(*) AS order_count
FROM sample
GROUP BY Segment
ORDER BY total_sales DESC;
