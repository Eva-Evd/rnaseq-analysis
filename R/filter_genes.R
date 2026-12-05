#' Remove low-expressed genes
#'
#' @param data List returned by `load_counts()`.
#' @param group_col Name of the sample table column with the tissue type.
#' @return A DGEList with only the genes that pass the expression filter.
#' @export
filter_counts <- function(data, group_col) {
  y <- edgeR::DGEList(counts = data$counts, samples = data$samples)
  keep <- edgeR::filterByExpr(y, group = data$samples[[group_col]])
  message(sum(keep), " of ", length(keep), " genes kept after filtering.")
  y[keep, , keep.lib.sizes = FALSE]
}