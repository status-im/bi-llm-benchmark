SELECT
  prompt_id,
  median(elapsed_time) AS median_time,
  max(elapsed_time) AS max_time,
  min(elapsed_time) AS min_time,
  sum(elapsed_time) as total_time_per_prompt,
  median(tokens) AS median_tokens,
  min(tokens) AS min_tokens,
  max(tokens) AS max_tokens
FROM benchmark.${inputs.benchmark_2.value}
GROUP BY prompt_id
