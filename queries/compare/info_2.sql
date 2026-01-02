SELECT
  model,
  context_size,
  inference,
  date,
  (SELECT sum(elapsed_time) FROM benchmark.${inputs.benchmark_2.value}) AS total_time
FROM benchmark.benchmarks
WHERE result_file = '${inputs.benchmark_2.value}'
