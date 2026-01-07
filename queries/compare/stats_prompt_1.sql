SELECT
  prompt_id,
  MEDIAN(elapsed_time) AS median_time,
  MAX(elapsed_time) AS max_time,
  MIN(elapsed_time) AS min_time,
  SUM(elapsed_time) as total_time,
  MEDIAN(tokens) AS median_tokens,
  MIN(tokens) AS min_tokens,
  MAX(tokens) AS max_tokens,
  PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY elapsed_time) AS time_p25,
  PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY elapsed_time) AS time_p50,
  PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY elapsed_time) AS time_p75,
  PERCENTILE_CONT(0.80) WITHIN GROUP (ORDER BY elapsed_time) AS time_p80,
  PERCENTILE_CONT(0.85) WITHIN GROUP (ORDER BY elapsed_time) AS time_p85,
  PERCENTILE_CONT(0.95) WITHIN GROUP (ORDER BY elapsed_time) AS time_p95,
  PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY tokens) AS tokens_p25,
  PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY tokens) AS tokens_p50,
  PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY tokens) AS tokens_p75,
  PERCENTILE_CONT(0.80) WITHIN GROUP (ORDER BY tokens) AS tokens_p80,
  PERCENTILE_CONT(0.85) WITHIN GROUP (ORDER BY tokens) AS tokens_p85,
  PERCENTILE_CONT(0.95) WITHIN GROUP (ORDER BY tokens) AS tokens_p95
FROM benchmark.${inputs.benchmark_1.value}
GROUP BY prompt_id
