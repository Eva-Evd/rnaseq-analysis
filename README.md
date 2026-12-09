# rnaseqEnrichment

RNA-seq differential expression and functional enrichment analysis in R.

## Project Overview

`rnaseqEnrichment` is an R package for analyzing RNA-sequencing (RNA-seq) count data. It provides functions for data import, low-expression filtering, differential gene expression analysis, functional enrichment, visualization, and Excel export.

The package was developed using the E-MTAB-2523 dataset as a case study, which contains partially paired colorectal carcinoma and healthy control tissue samples.

The main objective is to identify differentially expressed genes (DEGs) and investigate their associated biological processes and pathways.

## Features

### 1. Data Import and Filtering

- Import RNA-seq count data and sample metadata.
- Filter genes with low expression using edgeR.

### 2. Differential Expression Analysis

- Identify differentially expressed genes using edgeR.
- Account for partially paired samples using patient information.
- Apply false discovery rate (FDR) and log2 fold-change thresholds.

### 3. Functional Enrichment Analysis

Perform over-representation analysis using clusterProfiler:

- Gene Ontology (GO) enrichment analysis with `enrichGO`.
- KEGG pathway enrichment analysis with `enrichKEGG`.
- Convert gene identifiers from SYMBOL to ENTREZID for KEGG analysis.

### 4. Visualization and Export

- Visualize GO and KEGG enrichment results using dot plots.
- Visualize GO relationships using `cnetplot` and `treeplot`.
- Calculate term similarity with `pairwise_termsim` for tree plot visualization.
- Export differential expression and enrichment results to Excel.

## Package Functions

| Function | Description |
|---|---|
| `load_counts()` | Imports count data and sample metadata. |
| `filter_counts()` | Removes genes with low expression. |
| `run_deg()` | Performs differential expression analysis. |
| `run_go_enrichment()` | Performs GO over-representation analysis. |
| `run_kegg_enrichment()` | Performs KEGG pathway over-representation analysis. |
| `plot_go_dotplot()` | Creates a GO enrichment dot plot. |
| `plot_kegg_dotplot()` | Creates a KEGG enrichment dot plot. |
| `plot_go_cnet()` | Creates a GO category-gene network plot. |
| `plot_go_tree()` | Creates a GO term similarity tree plot. |
| `export_results()` | Exports analysis results to an Excel workbook. |

## Requirements

The package requires R (version 4.3.0 or later) and the following packages:

- `edgeR`
- `clusterProfiler`
- `enrichplot`
- `org.Hs.eg.db`
- `openxlsx`

These dependencies are declared in `DESCRIPTION`.

## Dataset

**Dataset:** E-MTAB-2523

The dataset contains RNA-seq count data and corresponding sample metadata for colorectal carcinoma and healthy control tissue samples.

The dataset was provided through the course seminar materials. It is used as a case study and is not included in the package archive.

## User Manual

See [`USER_MANUAL.html`](USER_MANUAL.html) for installation guidance, function descriptions, and a worked example using E-MTAB-2523.

## Authors

- Eva Evdokimova
- Bogna Michalowska

## Project Status

Version 0.1.0 initial package implementation.