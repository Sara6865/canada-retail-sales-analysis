
-- سوال ۱: کدوم استان‌ها بیشترین رشد فروش رو از ۲۰۱۸ تا ۲۰۲۵ داشتن؟
-- (۲۰۱۸ و ۲۰۲۵ چون هر دو سال کامل داده دارن)
-- ------------------------------------------------------------
WITH yearly AS (
    SELECT
        geography,
        year,
        SUM(sales_value) AS total_sales
    FROM sales
    WHERE adjustment = 'Seasonally adjusted'
      AND sales_type = 'Total retail sales'
      AND industry = 'Retail trade [44-45]'
      AND geo_level = 'Province'
      AND year IN (2018, 2025)
    GROUP BY geography, year
)
SELECT
    y2018.geography,
    ROUND(y2018.total_sales / 1e9, 2) AS sales_2018_billion,
    ROUND(y2025.total_sales / 1e9, 2) AS sales_2025_billion,
    ROUND(100.0 * (y2025.total_sales - y2018.total_sales) / y2018.total_sales, 1) AS growth_pct
FROM yearly y2018
JOIN yearly y2025
    ON y2018.geography = y2025.geography
    AND y2018.year = 2018 AND y2025.year = 2025
ORDER BY growth_pct DESC;


-- ------------------------------------------------------------
-- سوال ۲: الگوی فصلی فروش در کل کانادا چطوریه؟
-- (میانگین فروش هر ماه در طول سال‌های مختلف)
-- ------------------------------------------------------------
SELECT
    month,
    ROUND(AVG(sales_value) / 1e9, 2) AS avg_sales_billion
FROM sales
WHERE geography = 'Canada'
  AND adjustment = 'Unadjusted'   -- برای دیدن الگوی فصلی واقعی از داده خام استفاده می‌کنیم
  AND sales_type = 'Total retail sales'
  AND industry = 'Retail trade [44-45]'
GROUP BY month
ORDER BY month;


-- ------------------------------------------------------------
-- سوال ۳: کدوم شهرها (CMA) نسبت به میانگین کشوری بهتر عمل کردن؟
-- (رشد فروش هر شهر از ۲۰۱۸ تا ۲۰۲۵ در مقابل رشد کل کانادا)
-- ------------------------------------------------------------
WITH city_growth AS (
    SELECT
        geography,
        MAX(CASE WHEN year = 2018 THEN sales_value END) AS s2018,
        MAX(CASE WHEN year = 2025 THEN sales_value END) AS s2025
    FROM (
        SELECT geography, year, SUM(sales_value) AS sales_value
        FROM sales
        WHERE adjustment = 'Seasonally adjusted'
          AND sales_type = 'Total retail sales'
          AND industry = 'Retail trade [44-45]'
          AND geo_level = 'City'
          AND year IN (2018, 2025)
        GROUP BY geography, year
    )
    GROUP BY geography
)
SELECT
    geography,
    ROUND(100.0 * (s2025 - s2018) / s2018, 1) AS city_growth_pct
FROM city_growth
ORDER BY city_growth_pct DESC;


-- ------------------------------------------------------------
-- سوال ۴: سهم فروش آنلاین (e-commerce) از کل فروش در کانادا چطور تغییر کرده؟
-- ------------------------------------------------------------
SELECT
    year,
    ROUND(SUM(CASE WHEN sales_type = 'Retail e-commerce sales' THEN sales_value ELSE 0 END) / 1e9, 2) AS ecommerce_billion,
    ROUND(SUM(CASE WHEN sales_type = 'Total retail sales' THEN sales_value ELSE 0 END) / 1e9, 2) AS total_billion,
    ROUND(100.0 * SUM(CASE WHEN sales_type = 'Retail e-commerce sales' THEN sales_value ELSE 0 END)
          / SUM(CASE WHEN sales_type = 'Total retail sales' THEN sales_value ELSE 0 END), 2) AS ecommerce_share_pct
FROM sales
WHERE geography = 'Canada'
  AND adjustment = 'Seasonally adjusted'
  AND industry = 'Retail trade [44-45]'
GROUP BY year
ORDER BY year;
