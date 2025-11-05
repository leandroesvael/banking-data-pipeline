SELECT
  id_customer,
  has_loans,                   -- flag binária
  total_loan_balance,          -- valor total devedor
  loan_types                   -- lista ou label agregada: 'CONSIGNADO+PERSONAL'
FROM dw.product_b;
