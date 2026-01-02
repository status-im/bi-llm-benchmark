---
title: IFT LLM Benchmark
full_width: true
queries:
  - benchmarks.sql
  - prompts.sql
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

## List of benchamrks results

{#each benchmarks as benchmark}

- [{benchmark.model}](/{benchmark.result_file}) - done the <Value data={benchmark} column=date fmt='dddd mmmm d, yyyy' />. Inference used {benchmark.inference}.

{/each}
