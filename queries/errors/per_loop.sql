SELECT
  loop,
  SUM(error) as total_error
FROM ${errors_benchmark}
GROUP BY loop
