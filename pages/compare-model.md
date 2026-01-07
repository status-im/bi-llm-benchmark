---
title: Compare with all benchmarks
full_width: true
queries:
  - benchmarks.sql
  - info_1: compare/info_1.sql
  - stats_loop_1: compare/stats_loop_1.sql
  - stats_prompt_1: compare/stats_prompt_1.sql
  - benchmark_1: compare/benchmark_1.sql
  - stats_loop_all: stats_loop_all.sql
  - stats_prompt_all: stats_loop_all.sql
  - stats_loop_all_agg: compare/stats_loop_all_agg.sql
---

What to do:
* [ ] Select a model result and compare it with stats from all results, something like min(selected Moded) with min, max, medium(min(models))
* [ ] Make the stats depends on selected models

How to make it coherent ?
Idea For each stats of the models, show the a graph with the line a the stat and the min, max, and medium of all result

---


<Dropdown
    data={benchmarks}
    name=benchmark_1
    value=result_file
    label=model
    title="Compare Model"
    description="First result to compare"
    defaultValue="qwen3_30b_30k_ctx"
/>


## Global

The benchmarks off the model <Value data={info_1} column=model/> run took <Value data={info_1} column=total_time /> to execute.

It was done the <Value data={info_1} column=date /> using <Value data={info_1} column=inference /> and having a maxium context size of <Value data={info_1} column=context_size />

---

## Loop Comparaison

<Grid cols=2>

<Group>
<LineChart
  title="Median Response Time per Loop Comparaison (ms)"
  subtitle="Comparaison of selected benchmark median time with the aggregated results "
  data={stats_loop_all_agg}
  x=loop
  y={['bench_median_time', 'min_median_time', 'max_median_time', 'median_median_time']}
  colorPalette={['#C2F527', '#eb5752', '#27F2F5', '#2738F5' ] }
/>

<LineChart
  title="Min Response Time per Loop Comparaison (ms)"
  subtitle="Comparaison of selected benchmark minimun time with the aggregated results "
  data={stats_loop_all_agg}
  x=loop
  y={['bench_min_time', 'min_min_time', 'max_min_time', 'median_min_time']}
  colorPalette={['#C2F527', '#eb5752', '#27F2F5', '#2738F5' ] }
/>

<LineChart
  title="Max Response Time per Loop Comparaison (ms)"
  subtitle="Comparaison of selected benchmark maximum time with the aggregated results "
  data={stats_loop_all_agg}
  x=loop
  y={['bench_max_time', 'min_max_time', 'max_max_time', 'median_max_time']}
  colorPalette={['#C2F527', '#eb5752', '#27F2F5', '#2738F5' ] }
/>
</Group>
<Group>
<LineChart
  title="Median number of Tokens per Loop Comparaison"
  subtitle="Comparaison of selected benchmark median number of Tokens with the aggregated results"
  data={stats_loop_all_agg}
  x=loop
  y={['bench_median_tokens', 'min_median_tokens', 'max_median_tokens', 'median_median_tokens']}
  colorPalette={['#C2F527', '#eb5752', '#27F2F5', '#2738F5' ] }
/>

<LineChart
  title="Minimum number of Tokens per Loop Comparaison"
  subtitle="Comparaison of selected benchmark min number of Tokens with the aggregated results "
  data={stats_loop_all_agg}
  x=loop
  y={['bench_min_tokens', 'min_min_tokens', 'max_min_tokens', 'median_min_tokens']}
  colorPalette={['#C2F527', '#eb5752', '#27F2F5', '#2738F5' ] }
/>

<LineChart
  title="Maximum number of Tokens per Loop Comparaison"
  subtitle="Comparaison of selected benchmark maximum number of Tokens with the aggregated results "
  data={stats_loop_all_agg}
  x=loop
  y={['bench_max_tokens', 'min_max_tokens', 'max_max_tokens', 'median_max_tokens']}
  colorPalette={['#C2F527', '#eb5752', '#27F2F5', '#2738F5' ] }
/>

</Group>
</Grid>
