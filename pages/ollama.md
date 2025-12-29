---
title: Result Ollama Benchmark
---

<LastRefreshed/>

Here are the results of the benchmark using **Ollama** as Inference server and **deepseek-r1:32b** model
<Details title='Benchmark Process'>
The Benchmark consist of asking a series of questions 50 times.
</Details>

## Response Time

<BarChart
  data={stats}
  x=prompt_id
  y={['median_elapsed_time', 'min_elapsed_time', 'max_elapsed_time']}
  groupBy=prompt_id
  type=grouped
  title="Response Time (ms)"
/>


<LineChart
  data={stats}
  x=prompt_id
  y={['median_elapsed_time', 'min_elapsed_time', 'max_elapsed_time']}
  groupBy=prompt_id
  title="Response Time (ms)"
/>

<LineChart
  data={benchmarks}
  x=prompt_id
  y=elapsed_time
  series=loop
  facet=prompt_id
  title="All Response Times by Prompt"
/>

## Tokens


<BarChart
  data={stats}
  x=prompt_id
  y={['median_tokens', 'min_tokens', 'max_tokens']}
  groupBy=prompt_id
  type=grouped
  title="Token per reply"
/>

## Reply

<Dropdown
    data={benchmarks}
    name=prompt_dropdown
    title="Select a Prompt"
    defaultValue="1"
    value=prompt_id
/>

```sql replies
select
  r.prompt_id as prompt_id,
  r.loop as loop,
  r.tokens as tokens,
  r.elapsed_time as elapsed_time,
  r.reply as reply,
  p.prompt as prompt
from benchmark.ollama_l10_deepseek_r1_32b as r
inner join benchmark.prompts p on p.prompt_id = r.prompt_id
where r.prompt_id='${inputs.prompt_dropdown.value}'
```

<LineChart
    data={replies}
    x=loop
    y=elapsed_time
    y2=tokens
    y2SeriesType=bar
    labels=true
    yAxisTitle="Tokens and reply time per Prompt"
/>

{#each replies as reply}

### Loop {reply.loop}

{reply.reply}<LineBreak/>

{/each}


```sql benchmarks
SELECT
    prompt_id,
    'deepseek-r1:32b' as model,
    loop,
    elapsed_time,
    tokens,
    reply
FROM benchmark.ollama_l10_deepseek_r1_32b
```


```sql stats
  SELECT
    prompt_id,
    'deepseek-r1:32b' as model,
    median(elapsed_time) AS median_elapsed_time,
    max(elapsed_time) AS max_elapsed_time,
    min(elapsed_time) AS min_elapsed_time,
    median(tokens) AS median_tokens,
    min(tokens) AS min_tokens,
    max(tokens) AS max_tokens
  FROM benchmark.ollama_l10_deepseek_r1_32b
  GROUP BY prompt_id, model
```

