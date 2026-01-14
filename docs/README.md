# process-gdc-smk

Simple snakemake pipeline to download and prepare GDC RNA-seq expression data using `TCGAbiolinks`, then save the result as an RDS. Designed for CNS datasets (`TCGA-GBM`, `TCGA-LGG`, `CPTAC-3`) but can likely be reused for other GDC datasets.

## Pipeline
- Queries the GDC for a single project (configured in `config/config.yaml`)
- Downloads STAR count files (TSV)
- Builds a `SummarizedExperiment`
- Writes an RDS to `results/`

## Requirements
- `pixi` (recommended for env management)
- R + Bioconductor `TCGAbiolinks` (installed via `pixi.toml`)

## Quickstart
```bash
pixi install
pixi run snakemake --cores 1
```

## Configuration
Edit `config/config.yaml`:
- `project_id` (should be one of: `TCGA-GBM`, `TCGA-LGG`, `CPTAC-3`)
- `data_dir` (default: `data`)
- `results_dir` (default: `results`)
- `files_per_chunk` (controls download chunk size)

## Outputs
- `results/<project_id>.rds` (compressed `SummarizedExperiment`)
- Downloaded GDC files under `data/` (structure created by `TCGAbiolinks`)

## Layout
- `workflow/Snakefile` defines the pipeline
- `workflow/scripts/gdc_process.R` runs the GDC query/download/prepare
