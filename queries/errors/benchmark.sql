SELECT
    bench.prompt_id AS prompt_id,
    bench.loop AS loop,
    (stats.time_p95 / 2) AS low_rate,
    bench.elapsed_time as resp_time,
    IF(bench.elapsed_time < stats.time_p75/2, 1, 0) AS error
  FROM ${benchmark_1} AS bench
  INNER JOIN ${stats_prompt_1} stats on stats.prompt_id = bench.prompt_id
