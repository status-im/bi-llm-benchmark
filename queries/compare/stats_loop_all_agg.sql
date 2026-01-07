WITH stats_all AS(
SELECT
  loop,
  -- Time
  median(median_time) AS median_median_time,
  min(median_time) AS min_median_time,
  max(median_time) AS max_median_time,
  median(min_time) AS median_min_time,
  min(min_time) AS min_min_time,
  max(min_time) AS max_min_time,
  median(max_time) AS median_max_time,
  min(max_time) AS min_max_time,
  max(max_time) AS max_max_time,
  -- Tokens
  median(median_tokens) AS median_median_tokens,
  min(median_tokens) AS min_median_tokens,
  max(median_tokens) AS max_median_tokens,
  median(min_tokens) AS median_min_tokens,
  min(min_tokens) AS min_min_tokens,
  max(min_tokens) AS max_min_tokens,
  median(max_tokens) AS median_max_tokens,
  min(max_tokens) AS min_max_tokens,
  max(max_tokens) AS max_max_tokens
FROM ${stats_loop_all}
GROUP by loop
)

SELECT
  a.*,
  b.median_time as bench_median_time,
  b.min_time as bench_min_time,
  b.max_time as bench_max_time,
  b.median_tokens as bench_median_tokens,
  b.min_tokens as bench_min_tokens,
  b.max_tokens as bench_max_tokens
FROM stats_all AS a
JOIN ${stats_loop_1} b on b.loop = a.loop
