select
    model,
    context_size,
    result_file,
    inference,
    date,
    CONCAT(date, ' - ', model) AS full_name
FROM benchmark.benchmarks
ORDER BY full_name DESC
