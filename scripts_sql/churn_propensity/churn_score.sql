SELECT
  id_customer,
  churn_score,         -- ex: 0.0 a 1.0
  churn_risk_level     -- ex: 'LOW', 'MEDIUM', 'HIGH'
FROM dw.churn_score;
