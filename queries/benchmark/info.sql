select
    model,
    context_size,
    result_file,
    inference,
    date
from benchmark.benchmarks
where result_file = '${params.result_file}'
