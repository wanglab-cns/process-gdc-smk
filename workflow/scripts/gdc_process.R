library(TCGAbiolinks)

config <- snakemake@config
project_id <- config[["project_id"]]
data_directory <- config[["data_dir"]]
results_directory <- config[["results_dir"]]
files_per_chunk <- as.integer(config[["files_per_chunk"]])
output_rds <- snakemake@output[[1]]

dir.create(data_directory, showWarnings = FALSE, recursive = TRUE)
dir.create(results_directory, showWarnings = FALSE, recursive = TRUE)

query <- GDCquery(
  project = project_id,
  data.category = "Transcriptome Profiling",
  data.type = "Gene Expression Quantification",
  workflow.type = "STAR - Counts",
  access = "open",
  data.format = "TSV",
  experimental.strategy = "RNA-Seq"
)

GDCdownload(
  query = query,
  method = "api",
  directory = data_directory,
  files.per.chunk = files_per_chunk
)

se <- GDCprepare(
  query = query,
  save = FALSE,
  directory = data_directory,
  summarizedExperiment = TRUE,
  remove.files.prepared = FALSE
)

saveRDS(
  object = se,
  file = output_rds,
  compress = TRUE
)
