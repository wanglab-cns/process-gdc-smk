library(TCGAbiolinks)

# project_id <- "TCGA-GBM"
# project_id <- "TCGA-LGG"
project_id <- "CPTAC-3"

data_directory <- "data"
results_directory <- "results"
files_per_chunk <- 20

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
  file = file.path(results_directory, paste0(project_id, ".rds")),
  compress = TRUE
)
