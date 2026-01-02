select
    model,
    context_size,
    result_file,
    inference,
    date,
    CONCACT(date, ' - ', model) as full_name
from benchmark.benchmarks
ORDER BY full_name
