#' Remove low-expressed genes
#'
#'@description
#' Creates an edgeR DGEList from the output of [load_counts()] and removes
#' genes with too few counts, using [edgeR::filterByExpr()]. Prints how many
#' genes were kept.
#'
#' @param data List returned by `load_counts()`.
#' @param group_col Name of the sample table column with the tissue type.
#' @return A DGEList with only the genes that pass the expression filter.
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
#' dim(y)
filter_counts <- function(data, group_col) {
  y <- edgeR::DGEList(counts = data$counts, samples = data$samples)
  keep <- edgeR::filterByExpr(y, group = data$samples[[group_col]])
  message(sum(keep), " of ", length(keep), " genes kept after filtering.")
  y[keep, , keep.lib.sizes = FALSE]
}