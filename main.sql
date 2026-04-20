SELECT 
  c.customer_id,
  c.customer_name,
  SUM(o.order_total) AS total_spent,
  CASE
    WHEN SUM(o.order_total) < 1000 THEN 'Low'
    WHEN SUM(o.order_total) BETWEEN 1000 AND 5000 THEN 'Medium'
    WHEN SUM(o.order_total) BETWEEN 5000 AND 10000 THEN 'High'
    WHEN SUM(o.order_total) > 10000 THEN 'Very High'
  END AS customer_category
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY 
  c.customer_id, c.customer_name
ORDER BY 
  total_spent DESC;

SELECT 
  cc.customer_category,
  COUNT(c.customer_id) AS customer_count,
  SUM(c.total_spent) AS total_spent
FROM 
  (
    SELECT 
      c.customer_id,
      c.customer_name,
      SUM(o.order_total) AS total_spent,
      CASE
        WHEN SUM(o.order_total) < 1000 THEN 'Low'
        WHEN SUM(o.order_total) BETWEEN 1000 AND 5000 THEN 'Medium'
        WHEN SUM(o.order_total) BETWEEN 5000 AND 10000 THEN 'High'
        WHEN SUM(o.order_total) > 10000 THEN 'Very High'
      END AS customer_category
    FROM 
      customers c
      LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY 
      c.customer_id, c.customer_name
  ) c
  JOIN (
    SELECT 
      customer_id,
      customer_name,
      total_spent,
      CASE
        WHEN total_spent < 1000 THEN 'Low'
        WHEN total_spent BETWEEN 1000 AND 5000 THEN 'Medium'
        WHEN total_spent BETWEEN 5000 AND 10000 THEN 'High'
        WHEN total_spent > 10000 THEN 'Very High'
      END AS customer_category
    FROM 
      (
        SELECT 
          c.customer_id,
          c.customer_name,
          SUM(o.order_total) AS total_spent
        FROM 
          customers c
          LEFT JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY 
          c.customer_id, c.customer_name
      ) c
  ) cc ON c.customer_id = cc.customer_id AND c.customer_category = cc.customer_category
GROUP BY 
  cc.customer_category
ORDER BY 
  customer_count DESC;

SELECT 
  p.product_id,
  p.product_name,
  SUM(oi.product_quantity) AS product_quantity,
  c.customer_category
FROM 
  products p
  JOIN order_items oi ON p.product_id = oi.product_id
  JOIN orders o ON oi.order_id = o.order_id
  JOIN customers c ON o.customer_id = c.customer_id
  JOIN (
    SELECT 
      c.customer_id,
      CASE
        WHEN SUM(o.order_total) < 1000 THEN 'Low'
        WHEN SUM(o.order_total) BETWEEN 1000 AND 5000 THEN 'Medium'
        WHEN SUM(o.order_total) BETWEEN 5000 AND 10000 THEN 'High'
        WHEN SUM(o.order_total) > 10000 THEN 'Very High'
      END AS customer_category
    FROM 
      customers c
      LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY 
      c.customer_id
  ) cc ON c.customer_id = cc.customer_id
GROUP BY 
  p.product_id, p.product_name, c.customer_category
ORDER BY 
  product_quantity DESC;

SELECT 
  c.customer_id,
  c.customer_name,
  SUM(o.order_total) AS total_spent,
  cc.customer_category
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
  JOIN (
    SELECT 
      c.customer_id,
      CASE
        WHEN SUM(o.order_total) < 1000 THEN 'Low'
        WHEN SUM(o.order_total) BETWEEN 1000 AND 5000 THEN 'Medium'
        WHEN SUM(o.order_total) BETWEEN 5000 AND 10000 THEN 'High'
        WHEN SUM(o.order_total) > 10000 THEN 'Very High'
      END AS customer_category
    FROM 
      customers c
      LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY 
      c.customer_id
  ) cc ON c.customer_id = cc.customer_id
GROUP BY 
  c.customer_id, c.customer_name, cc.customer_category
ORDER BY 
  total_spent DESC;