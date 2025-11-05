SELECT
  id_customer,
  has_credit_card,             -- flag binária
  card_type,                   -- ex: 'GOLD', 'VIRTUAL', etc.
  credit_limit,                -- limite atual
  utilization_pct              -- uso médio do limite
FROM dw.product_a;
