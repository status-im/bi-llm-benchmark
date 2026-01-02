SELECT
  prompt_id,
  median(elapsed_time) AS median_elapsed_time,
  max(elapsed_time) AS max_elapsed_time,
  min(elapsed_time) AS min_elapsed_time,
  sum(elapsed_time) as total_time_per_prompt,
  median(tokens) AS median_tokens,
  min(tokens) AS min_tokens,
  max(tokens) AS max_tokens
FROM benchmark.${params.result_file}
GROUP BY prompt_id
