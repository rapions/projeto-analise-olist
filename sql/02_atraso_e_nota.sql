WITH base AS (
  SELECT o.order_id,
         CASE WHEN julianday(o.order_delivered_customer_date)
                   > julianday(o.order_estimated_delivery_date)
              THEN 'Atrasado' ELSE 'No prazo' END AS situacao,
         AVG(r.review_score) AS nota
  FROM orders o
  JOIN reviews r ON r.order_id = o.order_id
  WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
  GROUP BY o.order_id
)
SELECT situacao,
       COUNT(*) AS pedidos,
       ROUND(AVG(nota), 2) AS nota_media
FROM base
GROUP BY situacao;
