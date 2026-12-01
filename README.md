# RNA-seq Differential Gene Expression and Enrichment Analysis

## Project Overview

This project focuses on importing and analyzing RNA-sequencing (RNA-seq) count data in R, using the E-MTAB-2523 dataset as a case study.

The dataset contains partially paired samples from colorectal carcinoma tissue and healthy control tissue.

The main objective is to identify differentially expressed genes between carcinoma and normal samples and investigate their biological functions and associated pathways.

## Objectives

### 1. Import and Filter RNA-seq Data

- Import RNA-seq count data into R.
- Import and inspect the corresponding sample metadata.
- Perform filtering to remove low-expressed genes.

### 2. Differential Gene Expression Analysis

- Perform statistical analysis to identify differentially expressed genes between colorectal carcinoma and normal tissue.
- Apply false discovery rate (FDR) and log2 fold change thresholds to identify significant genes.

### 3. Functional Enrichment Analysis

Perform over-representation analysis using the `clusterProfiler` R package.

- Gene Ontology (GO) enrichment analysis using `enrichGO`.
- KEGG pathway enrichment analysis using `enrichKEGG`.
- Convert gene identifiers from SYMBOL to ENTREZID using `bitr` for KEGG analysis.

Alternatively, gene set enrichment analysis (GSEA) can be performed using `gseGO` and `gseKEGG`.

### 4. Data Export and Visualization

- Export the differentially expressed gene table to Excel.
- Visualize enrichment results using:
  - `cnetplot`
  - `dotplot`
  - `treeplot`
- Calculate term similarity using `pairwise_termsim` for treeplot visualization.

## Dataset

**Dataset:** E-MTAB-2523

**Source:** Seminar materials available through Canvas.

The dataset includes RNA-seq count data and a corresponding sample table containing colorectal carcinoma and healthy control tissue samples.

## Tools and R Packages

- R
- RStudio
- Bioconductor
- clusterProfiler
- DESeq2
- org.Hs.eg.db
- AnnotationDbi
- readxl
- writexl
- ggplot2

## Project Status

In progress.

## Author

Eva Evdokimova
