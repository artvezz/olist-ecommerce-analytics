

USE olist_db;

SELECT 'customers' AS tabela, COUNT(*) AS linhas FROM olist_customers_dataset
UNION ALL
SELECT 'sellers',   COUNT(*) FROM olist_sellers_dataset
UNION ALL
SELECT 'products',  COUNT(*) FROM olist_products_dataset
UNION ALL
SELECT 'orders',    COUNT(*) FROM olist_orders_dataset
UNION ALL
SELECT 'items',     COUNT(*) FROM olist_order_items_dataset
UNION ALL
SELECT 'payments',  COUNT(*) FROM olist_order_payments_dataset
UNION ALL
SELECT 'reviews',   COUNT(*) FROM olist_order_reviews_dataset;



-- 1. Faturamento total e ticket médio
SELECT 
    COUNT(DISTINCT o.order_id)                        AS total_pedidos,
    ROUND(SUM(oi.price + oi.freight_value), 2)        AS faturamento_total,
    ROUND(AVG(oi.price + oi.freight_value), 2)        AS ticket_medio
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';


-- 2. Faturamento por mês
SELECT 
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS ano_mes,
    COUNT(DISTINCT o.order_id)                        AS total_pedidos,
    ROUND(SUM(oi.price + oi.freight_value), 2)        AS faturamento
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY ano_mes
ORDER BY ano_mes;


-- 3. Top 10 estados por faturamento
SELECT 
    c.customer_state                                  AS estado,
    COUNT(DISTINCT o.order_id)                        AS total_pedidos,
    ROUND(SUM(oi.price + oi.freight_value), 2)        AS faturamento
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi ON o.order_id = oi.order_id
JOIN olist_customers_dataset c    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY estado
ORDER BY faturamento DESC
LIMIT 10;

-- 4. Taxa de atraso nas entregas
SELECT
    COUNT(*) AS total_entregues,
    SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date 
        THEN 1 ELSE 0 END) AS entregues_com_atraso,
    ROUND(100.0 * SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date 
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_atraso
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;
  
  -- 5. Média de dias de atraso por estado
SELECT
    c.customer_state AS estado,
    COUNT(*) AS total_pedidos,
    ROUND(AVG(DATEDIFF(o.order_delivered_customer_date, 
                       o.order_estimated_delivery_date)), 1) AS media_dias_atraso
FROM olist_orders_dataset o
JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY estado
ORDER BY media_dias_atraso DESC
LIMIT 10;

-- 6. Nota média de avaliação geral
SELECT
    ROUND(AVG(review_score), 2) AS nota_media,
    COUNT(*) AS total_avaliacoes,
    SUM(CASE WHEN review_score = 5 THEN 1 ELSE 0 END) AS notas_5,
    SUM(CASE WHEN review_score <= 2 THEN 1 ELSE 0 END) AS notas_ruins
FROM olist_order_reviews_dataset;

-- 7. Top 10 categorias por faturamento (em inglês)
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name) AS categoria,
    COUNT(DISTINCT oi.order_id)                        AS total_pedidos,
    ROUND(SUM(oi.price + oi.freight_value), 2)         AS faturamento,
    ROUND(AVG(oi.price), 2)                            AS ticket_medio
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p        ON oi.product_id = p.product_id
JOIN olist_orders_dataset o          ON oi.order_id = o.order_id
LEFT JOIN product_category_translation t ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY categoria
ORDER BY faturamento DESC
LIMIT 10;

-- 8. Nota média por categoria (melhores e piores)
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name) AS categoria,
    ROUND(AVG(r.review_score), 2) AS nota_media,
    COUNT(*) AS total_avaliacoes
FROM olist_order_reviews_dataset r
JOIN olist_orders_dataset o          ON r.order_id = o.order_id
JOIN olist_order_items_dataset oi    ON o.order_id = oi.order_id
JOIN olist_products_dataset p        ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY categoria
HAVING total_avaliacoes > 100
ORDER BY nota_media DESC
LIMIT 10;