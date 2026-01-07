---
title: Benchmark result
full_width: true
queries:
  - benchmarks.sql
  - info_1: compare/info_1.sql
  - stats_loop_1: compare/stats_loop_1.sql
  - stats_prompt_1: compare/stats_prompt_1.sql
  - benchmark_1: compare/benchmark_1.sql
  - result_per_prompt: benchmark/result_per_prompt.sql
  - errors/benchmark.sql
  - errors/per_loop.sql
  - errors/per_prompt.sql
---

<Dropdown
    data={benchmarks}
    name=benchmark_1
    value=result_file
    label=full_name
    title="Select Model"
/>

## Global

The benchmarks off the model <Value data={info_1} column=model/> run took <Value data={info_1} column=total_time /> to execute.


It was done the <Value data={info_1} column=date /> using <Value data={info_1} column=inference /> and having a maxium context size of <Value data={info_1} column=context_size />.

<Tabs fullWidth=true>

<Tab label="Errors">

### Errors

<BarChart
    title="Error per loop"
    data={errors_per_loop}
    x=loop
    y=total_error
/>

<BarChart
    title="Error per Prompt"
    data={errors_per_prompt}
    x=prompt_id
    y=total_error
/>


</Tab>

<Tab label="Response Time Repartition">

### Response Time Repartition

<LineChart
  data={stats_loop_1}
  x=loop
  y={['time_p25', 'time_p50', 'time_p75', 'time_p80', 'time_p85', 'time_p95']}
/>

<Heatmap
    data={benchmark_1}
    x=prompt_id
    y=loop
    mobileValueLabel=true
    valueLabels=false
    value=elapsed_time
/>

</Tab>

<Tab label="Response Lenght Repartition">

### Response lenght Repartition


<LineChart
  data={stats_loop_1}
  x=loop
  y={['tokens_p25', 'tokens_p50', 'tokens_p75', 'tokens_p80', 'tokens_p85', 'tokens_p95']}
/>

<Heatmap
    data={benchmark_1}
    x=prompt_id
    y=loop
    mobileValueLabel=true
    valueLabels=false
    value=tokens
/>

</Tab>

</Tabs>

---

## Details

### Results Per loop

<DataTable data={stats_loop_1}>
    <Column id=loop />
    <Column id=median_time align=center/>
    <Column id=max_time align=center/>
    <Column id=min_time align=center/>
    <Column id=total_time align=center/>
    <Column id=median_tokens align=center/>
    <Column id=min_tokens align=center/>
    <Column id=max_tokens align=center/>
</DataTable>

<LineChart
  data={stats_loop_1}
  x=loop
  y={['median_time', 'min_time', 'max_time']}
  groupBy=prompt_id
  title="Response Time (ms)"
/>
 <BarChart
  data={stats_loop_1}
  x=loop
  y={['median_tokens', 'min_tokens', 'max_tokens']}
  groupBy=prompt_id
  type=grouped
  title="Token per reply"
/>

---

### Results Per prompt

<DataTable data={stats_prompt_1}>
    <Column id=prompt_id />
    <Column id=median_time align=center/>
    <Column id=max_time align=center/>
    <Column id=min_time align=center/>
    <Column id=total_time align=center/>
    <Column id=median_tokens align=center/>
    <Column id=min_tokens align=center/>
    <Column id=max_tokens align=center/>
</DataTable>
<LineChart
  data={stats_prompt_1}
  x=prompt_id
  y={['median_time', 'min_time', 'max_time']}
  groupBy=prompt_id
  title="Response Time (ms)"
/>
 <BarChart
  data={stats_prompt_1}
  x=prompt_id
  y={['median_tokens', 'min_tokens', 'max_tokens']}
  groupBy=prompt_id
  type=grouped
  title="Token per reply"
/>


---

## Reply

<Dropdown
    data={benchmark_1}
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


<Tabs fullWidth=true>
{#each result_per_prompt as reply}
    <Tab label="Loop {reply.loop}">
        <Alert status="info">
            <Value data={reply} column=prompt />
        </Alert>
        <Value data={reply} column=reply />
    </Tab>
{/each}
</Tabs>

