SELECT
  id_customer,
  has_insurance,              -- flag binária
  insurance_types,            -- ex: 'LIFE+CREDIT_PROTECTION'
  monthly_premium_avg         -- valor médio pago
FROM dw.product_c;
