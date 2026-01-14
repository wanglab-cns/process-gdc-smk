# data/

Staging area for raw files downloaded from the GDC by the Snakemake pipeline.

## What to expect
- Files and subdirectories created by `GDCdownload()`
- Potentially large downloads depending on the selected `project_id`

## Usage
This directory is written by the `gdc_process` rule and typically should not be edited by hand.
