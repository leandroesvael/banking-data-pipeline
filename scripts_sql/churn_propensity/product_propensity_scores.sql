SELECT
  id_customer,
  propensity_product_a,  -- probabilidade entre 0–1
  propensity_product_b,
  propensity_product_c
FROM dw.product_propensity_scores;
