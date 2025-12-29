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
  title="Token per reply"
/>

## Reply

<DataTable data={benchmarks} groupBy=prompt_id>
  <Column id="loop" title="Loop"/>
  <Column id="reply" title="Reply"/>
</DataTable>



```sql benchmarks
SELECT
    prompt_id,
    'deepseek-r1:32b' as model,
    loop,
    elapsed_time,
    tokens,
    reply
FROM ollama_result.l10_result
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
  FROM ollama_result.l10_result
  GROUP BY prompt_id, model
```
