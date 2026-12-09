#' Import RNA-seq counts and sample table
#'
#'@description
#' Reads a count matrix and a sample table from text files, uses the first
#' column of the count file as gene names, and orders the sample table to
#' match the columns of the count matrix. Stops with an error if the gene
#' names are duplicated or if the sample names do not match.
#'
#' @param counts_file Path to the count matrix. The first column must hold
#'   gene symbols, the other columns are samples.
#' @param sample_file Path to the sample table.
#' @param sample_col Name of the column in the sample table that holds
#'   the sample names (default "sample").
#'   
#' @return A list with `counts` and `samples`.
#' 
#' @export
#' 
#' @examples
#' counts_file <- system.file("extdata", "E-MTAB-2523.counts.txt",
#'                            package = "rnaseqEnrichment")
#' sample_file <- system.file("extdata", "E-MTAB-2523_sample table.txt",
#'                            package = "rnaseqEnrichment")
#' d <- load_counts(counts_file, sample_file)
#' dim(d$counts)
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