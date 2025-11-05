SELECT
  id_customer,
  risk_score,               -- valor numérico
  risk_grade                -- ex: 'A', 'B', 'C'
FROM dw.risk_score;
