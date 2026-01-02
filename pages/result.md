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

It was done the <Value data={info_1} column=date /> using <Value data={info_1} column=inference /> and having a maxium context size of <Value data={info_1} column=context_size />

---

## Result Per loop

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

# Result Per prompt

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

## Reply

<Dropdown
    data={benchmark_1}
    name=prompt_dropdown
    title="Select a Prompt"
    value=prompt_id
    defaultValue=0
/>

<LineChart
    data={benchmark_1}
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

