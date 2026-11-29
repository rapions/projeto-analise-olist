SELECT COUNT(*) AS clientes,
       SUM(CASE WHEN qtd > 1 THEN 1 ELSE 0 END) AS recorrentes,
       ROUND(100.0 * SUM(CASE WHEN qtd > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_recorrentes
FROM (
  SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS qtd
  FROM orders o
  JOIN customers c ON c.customer_id = o.customer_id
  GROUP BY c.customer_unique_id
);
