WITH temp AS (
  SELECT
    bench.prompt_id AS prompt_id,
    bench.loop AS loop,
    IF(bench.elapsed_time < stats.time_p75/2, true, false) AS isError
  FROM ${benchmark_1} AS bench
  INNER JOIN ${stats_promt_1} stats on stats.prompt_id = bench.prompt_id
)
SELECT
 *
FROM temp
WHERE isError = true
