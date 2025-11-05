SELECT
  id_customer,
  income_range,             -- ex: 'LOW', 'MEDIUM', 'HIGH'
  primary_income_type,      -- ex: 'SALARIED', 'SELF_EMPLOYED'
  income_stability_score    -- score numérico
FROM dw.income_profile;
