SELECT
  prompt_id,
  SUM(error) as total_error
FROM ${errors_benchmark}
GROUP BY prompt_id
