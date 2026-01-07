---
title: IFT LLM Benchmark
full_width: true
queries:
  - benchmarks.sql
  - prompts.sql
  - stats_loop_all.sql
  - stats_prompt_all.sql
---

## Process

The benchmark process is quite simple, it consist of asking an inference server a series of prompt, calculate the response time and the number of token of the reply.

The prompts used where AI generated to concern the following themes:
* Privacy
* Civil Liberty
* Cryptocurrency
* Decentralization

To make the results comparables, the benchmark consist of asking the prompts muliple times.

<Details title="List of Prompts">
The prompts used for benchmarking are the following:

{#each prompts as prompt}

{prompt.prompt_id}. {prompt.prompt}

{/each}
</Details>

## Global result

<Grid cols=2>
<Group>

### Per loop

<BarChart
    title="Total Time per Loop"
    data={stats_loop_all}
    series=model
    x=loop
    y=total_time
    type=grouped
/>

<LineChart
  title="Median time per loop"
  data={stats_loop_all}
  x=loop
  y=median_time
  series=model
/>

<LineChart
  title="Median token per loop"
  data={stats_loop_all}
  x=loop
  y=median_tokens
  series=model
/>
</Group>

<Group>

### Per prompt

<BarChart
    title="Total time per Prompt"
    data={stats_prompt_all}
    series=model
    x=prompt_id
    y=total_time
    type=grouped
/>


<LineChart
  title="Median time per prompt"
  data={stats_prompt_all}
  x=prompt_id
  y=median_time
  series=model
/>

<LineChart
  title="Median token per prompt"
  data={stats_prompt_all}
  x=prompt_id
  y=median_tokens
  series=model
/>
</Group>

</Grid>

## Look at the results

- [Single result](/result.md)
- [Compare two results](./compare-models.md)
- [Compare a Model with the entire results sets](./compare-models.md)
