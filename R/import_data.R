#' Import RNA-seq counts and sample table
#'
#' @param counts_file Path to the count matrix. The first column must hold
#'   gene symbols, the other columns are samples.
#' @param sample_file Path to the sample table.
#' @param sample_col Name of the column in the sample table that holds
#'   the sample names (default "sample").
#' @return A list with `counts` and `samples`.
#' @export
load_counts <- function(counts_file, sample_file, sample_col = "sample") {
  counts  <- read.delim(counts_file, check.names = FALSE, stringsAsFactors = FALSE)
  samples <- read.delim(sample_file, stringsAsFactors = FALSE)
  
  if (anyDuplicated(counts[[1]]) > 0) {
    stop("The first column of the count file contains duplicated gene names.")
  }
  rownames(counts) <- counts[[1]]
  counts <- counts[, -1]
  
  if (!all(colnames(counts) %in% samples[[sample_col]])) {
    stop("Sample names in the count matrix and sample table do not match.")
  }
  samples <- samples[match(colnames(counts), samples[[sample_col]]), ]
  
  list(counts = counts, samples = samples)
}