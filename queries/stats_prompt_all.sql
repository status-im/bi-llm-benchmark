SELECT
  'ollama_l10_deepseek_r1_32b' as model,
  prompt_id,
  median(elapsed_time) AS median_time,
  max(elapsed_time) AS max_time,
  min(elapsed_time) AS min_time,
  sum(elapsed_time) as total_time,
  median(tokens) AS median_tokens,
  min(tokens) AS min_tokens,
  max(tokens) AS max_tokens
FROM benchmark.ollama_l10_deepseek_r1_32b
GROUP BY prompt_id
UNION ALL
SELECT
  'qwen3_30b_30k_ctx' as model,
  prompt_id,
  median(elapsed_time) AS median_time,
  max(elapsed_time) AS max_time,
  min(elapsed_time) AS min_time,
  sum(elapsed_time) as total_time,
  median(tokens) AS median_tokens,
  min(tokens) AS min_tokens,
  max(tokens) AS max_tokens
FROM benchmark.qwen3_30b_30k_ctx
GROUP BY prompt_id
UNION ALL
SELECT
  'ministral3_8b_10k_ctx' as model,
  prompt_id,
  median(elapsed_time) AS median_time,
  max(elapsed_time) AS max_time,
  min(elapsed_time) AS min_time,
  sum(elapsed_time) as total_time,
  median(tokens) AS median_tokens,
  min(tokens) AS min_tokens,
  max(tokens) AS max_tokens
FROM benchmark.ministral3_8b_10k_ctx
GROUP BY prompt_id
UNION ALL
SELECT
  'oss_20b_10k_ctx' as model,
  prompt_id,
  median(elapsed_time) AS median_time,
  max(elapsed_time) AS max_time,
  min(elapsed_time) AS min_time,
  sum(elapsed_time) as total_time,
  median(tokens) AS median_tokens,
  min(tokens) AS min_tokens,
  max(tokens) AS max_tokens
FROM benchmark.oss_20b_10k_ctx
GROUP BY prompt_id
