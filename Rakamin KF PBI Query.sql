SELECT 
  a.transaction_id,
  a.date,
  a.branch_id,
  c.branch_name,
  c.kota,
  c.provinsi,
  c.rating AS rating_cabang,
  a.customer_name,
  a.product_id,
  d.product_name,
  a.price AS actual_price,
  a.discount_percentage,
  CASE
    WHEN a.price <= 50000 THEN 0.10
    WHEN a.price > 50000 AND a.price <= 100000 THEN 0.15
    WHEN a.price > 100000 AND a.price <= 300000 THEN 0.20
    WHEN a.price > 300000 AND a.price <= 500000 THEN 0.25
    WHEN a.price > 500000 THEN 0.30
  END AS persentase_gross_laba,
  a.price *
    CASE
    WHEN a.price <= 50000 THEN 0.10
    WHEN a.price > 50000 AND a.price <= 100000 THEN 0.15
    WHEN a.price > 100000 AND a.price <= 300000 THEN 0.20
    WHEN a.price > 300000 AND a.price <= 500000 THEN 0.25
    WHEN a.price > 500000 THEN 0.30
    END
  AS nett_profit,
  a.rating AS rating_transaksi
FROM `rakamin-kf-analytics-472805.kimia_farma.kf_final_transaction` AS a
JOIN `rakamin-kf-analytics-472805.kimia_farma.kf_inventory` AS b
  ON a.product_id = b.product_id 
JOIN `rakamin-kf-analytics-472805.kimia_farma.kf_kantor_cabang` AS c
  ON a.branch_id = c.branch_id
JOIN `rakamin-kf-analytics-472805.kimia_farma.kf_product` AS d
  ON a.product_id = d.product_id