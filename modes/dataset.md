---
mode: dataset
description: a structured collection of data — scraped, synthetic, curated, or labeled — built to train, evaluate, or power a downstream system
---

# dataset mode

covers projects where the output is data, not a document or UI: training sets, eval benchmarks, labeled annotation jobs, scraped corpora, synthetic data pipelines. different from a research task because the quality of the data directly determines the quality of whatever consumes it. different from a database because the shape and labeling decisions are deliberate design choices, not just storage. the failure mode this prevents: building a dataset that's clean on the surface but poisoned at the label level — perfectly formatted rows that encode the wrong signal for the model or analyst consuming them.

## Starter questions

1. **what is the downstream system consuming this data, and what does it need from each row — a label, a score, a text pair, a bounding box?** — *rec: define the schema from the consumer backward; if you don't know what the model needs, you don't know what to collect*
2. **what is the source of each data point — scraped, human-labeled, synthetic, or existing internal logs?** — *rec: human-labeled for anything requiring judgment; synthetic for augmentation only, never as a primary source for fine-tuning*
3. **what is the known bias or blind spot in this dataset, and how will you document it?** — *rec: write the limitations section before the collection is done, not after — it forces you to catch problems while you can still fix them*
4. **what is the train/eval/test split, and is the test set held out from anyone who touches the training pipeline?** — *rec: 70/15/15 minimum; the test set must be sealed and never used for any decision until final evaluation — not even for debugging*
5. **what is the storage format and access pattern — CSV, Parquet, JSONL, HuggingFace dataset — and who needs to read it?** — *rec: JSONL for text/LLM data, Parquet for tabular; pick the format the downstream tooling expects natively, not the one easiest to export*
