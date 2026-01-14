# process-gdc-smk

Download and prepare GDC RNA-seq expression data using `TCGAbiolinks`, then save the result as an RDS.

## What this does
- Queries the GDC for a single project (see `process.R`)
- Downloads STAR count files (TSV)
- Builds a `SummarizedExperiment`
- Writes an RDS to `results/`

## Requirements
- `pixi` (recommended for env management)
- R + Bioconductor `TCGAbiolinks` (installed via `pixi.toml`)

## Quickstart
```bash
pixi install
pixi run Rscript process.R
```

## Configuration
Edit `process.R` to change:
- `project_id` (e.g. `TCGA-GBM`, `TCGA-LGG`, `CPTAC-3`)
- `data_directory` (defaults to `data`)
- `results_directory` (defaults to `results`)
- `files_per_chunk` (controls download chunk size)

## Outputs
- `results/<project_id>.rds` (compressed `SummarizedExperiment`)
- Downloaded GDC files under `data/` (structure created by `TCGAbiolinks`)

## Notes
This repo is a minimal script-based workflow. Snakemake-style pipeline TBD.
