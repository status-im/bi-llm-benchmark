select
  r.prompt_id as prompt_id,
  r.loop as loop,
  r.tokens as tokens,
  r.elapsed_time as elapsed_time,
  r.reply as reply,
  p.prompt as prompt
from benchmark.${inputs.benchmark_1.value} AS r
inner join benchmark.prompts p on p.prompt_id = r.prompt_id
where r.prompt_id = '${inputs.prompt_dropdown.value}'
