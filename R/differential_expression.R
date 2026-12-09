#' Find differentially expressed genes (carcinoma vs normal)
#'
#' @description
#' Tests for differential expression with edgeR's quasi-likelihood method.
#' If the samples come from the same individuals (paired design), the
#' individual is included in the model. Genes are then filtered on FDR and
#' absolute log2 fold change.
#'
#' @param y A DGEList returned by `filter_counts()`.
#' @param group_col Name of the sample table column with the tissue type
#'   (e.g. "disease").
#' @param patient_col Name of the sample table column with the individual
#'   (e.g. "individual").
#' @param ref_level The group to compare against (default "normal"). A
#'   positive log2 fold change means higher expression in the other group.
#' @param fdr FDR cutoff for significant genes (default 0.05).
#' @param lfc Absolute log2 fold change cutoff (default 1).
#' 
#' @return A list with `all` (results for every gene) and `degs` (only the
#'   genes passing both cutoffs). Both are data frames with a `gene` column.
#' 
#' @export
#' 
#' @examples
#' counts_file <- system.file("extdata", "E-MTAB-2523.counts.txt",
#'                            package = "rnaseqEnrichment")
#' sample_file <- system.file("extdata", "E-MTAB-2523_sample table.txt",
#'                            package = "rnaseqEnrichment")
#' d <- load_counts(counts_file, sample_file)
#' y <- filter_counts(d, group_col = "disease")
#' res <- run_deg(y, group_col = "disease", patient_col = "individual")
#' head(res$degs)
run_deg <- function(y, group_col, patient_col, ref_level = "normal",
                    fdr = 0.05, lfc = 1) {
  if (!all(c(group_col, patient_col) %in% colnames(y$samples))) {
    stop("group_col and patient_col must be columns in the sample table.")
  }
  
  group   <- relevel(factor(y$samples[[group_col]]), ref = ref_level)
  patient <- factor(y$samples[[patient_col]])
  design  <- model.matrix(~ patient + group)
  
  y   <- edgeR::calcNormFactors(y)
  y   <- edgeR::estimateDisp(y, design)
  fit <- edgeR::glmQLFit(y, design)
  res <- edgeR::glmQLFTest(fit, coef = ncol(design))
  
  all_genes <- edgeR::topTags(res, n = Inf)$table
  all_genes <- data.frame(gene = rownames(all_genes), all_genes,
                          row.names = NULL)
  degs <- all_genes[all_genes$FDR < fdr & abs(all_genes$logFC) > lfc, ]
  
  message(nrow(degs), " DEGs found (FDR < ", fdr, ", |log2FC| > ", lfc, ").")
  list(all = all_genes, degs = degs)
}