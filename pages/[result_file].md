---
title: Benchmark result on vLLM
queries:
  - result: benchmark/result.sql
  - result_per_prompt: benchmark/result_per_prompt.sql
  - stats: benchmark/stats.sql
  - benchmark_info: benchmark/info.sql
---


<LastRefreshed/>

Here are the results of the benchmark using **<Value data={benchmark_info} column=inference />** as Inference server and **<Value data={benchmark_info} column=model/>** model.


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
  data={result}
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
    data={result}
    name=prompt_dropdown
    title="Select a Prompt"
    value=prompt_id
    defaultValue=0
/>

<LineChart
    data={result_per_prompt}
    x=loop
    y=elapsed_time
    y2=tokens
    y2SeriesType=bar
    labels=true
    yAxisTitle="Tokens and reply time per Prompt"
/>

{#each result_per_prompt as reply}

### Loop {reply.loop}

{reply.reply}<LineBreak/>

{/each}

