---
title: Compare two results
full_width: true
queries:
  - benchmarks.sql
  - info_1: compare/info_1.sql
  - stats_loop_1: compare/stats_loop_1.sql
  - stats_prompt_1: compare/stats_prompt_1.sql
  - benchmark_1: compare/benchmark_1.sql
  - info_2: compare/info_2.sql
  - stats_loop_2: compare/stats_loop_2.sql
  - stats_prompt_2: compare/stats_prompt_2.sql
  - benchmark_2: compare/benchmark_2.sql

---
<Grid cols=2>
<Dropdown
    data={benchmarks}
    name=benchmark_1
    value=result_file
    label=model
    title="Compare Model"
    defaultValue="qwen3_30b_30k_ctx"
/>
<Dropdown
    data={benchmarks}
    name=benchmark_2
    value=result_file
    label=model
    title="With Model"
    defaultValue="ministral3_8b_10k_ctx"
/>
</Grid>

## Global

<Grid cols=2>
    <Group>
The benchmarks off the model <Value data={info_1} column=model/> run took <Value data={info_1} column=total_time /> to execute.

It was done the <Value data={info_1} column=date /> using <Value data={info_1} column=inference /> and having a maxium context size of <Value data={info_1} column=context_size />
    </Group>
    <Group>
The benchmarks off the model <Value data={info_2} column=model/> run took <Value data={info_2} column=total_time /> to execute.

It was done the <Value data={info_2} column=date /> using <Value data={info_2} column=inference /> and having a maxium context size of <Value data={info_2} column=context_size />
    </Group>
</Grid>

---

## Result Per loop

<Grid cols=2>
    <Group>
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
    </Group>
    <Group>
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
          data={stats_loop_2}
          x=loop
          y={['median_time', 'min_time', 'max_time']}
          groupBy=prompt_id
          title="Response Time (ms)"
        />
           <BarChart
          data={stats_loop_2}
          x=loop
          y={['median_tokens', 'min_tokens', 'max_tokens']}
          groupBy=prompt_id
          type=grouped
          title="Token per reply"
        />
    </Group>
</Grid>

---

# Result Per prompt
<Grid cols=2>
    <Group>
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
    </Group>
    <Group>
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
          data={stats_prompt_2}
          x=prompt_id
          y={['median_time', 'min_time', 'max_time']}
          groupBy=prompt_id
          title="Response Time (ms)"
        />
        <BarChart
          data={stats_prompt_2}
          x=prompt_id
          y={['median_tokens', 'min_tokens', 'max_tokens']}
          groupBy=prompt_id
          type=grouped
          title="Token per reply"
        />
    </Group>
</Grid>


