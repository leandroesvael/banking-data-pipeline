SELECT
  id_customer,
  has_credit_card,          -- flag binária
  has_loans,                -- flag binária
  credit_utilization_rate,  -- % de uso do limite
  is_delinquent             -- flag binária
FROM dw.credit_flags;
