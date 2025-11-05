SELECT
  id_customer,
  active_app_user,      -- flag binária: usa app ativamente
  total_sessions_month  -- número de sessões no mês
FROM dw.digital_access;
