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

## Look at the results

- [Single result](/result.md)
- [Compare two results](./compare-models.md)
- [Compare a Model with the entire results sets](./compare-models.md)
