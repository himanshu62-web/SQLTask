-- T3. Supplier Share of Revenue
-- Calculating each supplier's revenue
-- joinnig the four tables and calculate revenue for each supplier.

/*SELECT DATABASE();

DESCRIBE supplier_3nf;*/
SELECT * FROM supplier_3nf;
SELECT * 
FROM (

SELECT
supplier_id,
supplier_name,
supplier_Revenue,
Concat(ROUND(supplier_Revenue * 100 /SUM(supplier_Revenue) OVER(),2), '%'
)AS share_pct  
FROM (  -- Calculate revenue for each supplier
SELECT -- 
s.supplier_id,
s.supplier_name,
sum(oi.total_amount) AS supplier_Revenue
FROM supplier_3nf s

INNER JOIN product_3nf p
ON p.supplier_id = s.supplier_id 

INNER JOIN order_item_3nf oi 
ON p.product_id = oi.product_id

INNER JOIN order_3nf o 
ON oi.order_id = o.order_id
  WHERE o.order_status = 'Completed'
  GROUP BY s.supplier_id,s.supplier_name

) AS supplier_total -- firstsubquey 
)AS supplier_shares

WHERE share_pct >= 5 

ORDER BY share_pct DESC; 



SELECT * FROM order_item_3nf oin 
SELECT * FROM order_3nf 
\













