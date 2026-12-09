#' Perform Gene Ontology over-representation analysis
#'
#' @description
#' Identifies enriched Gene Ontology terms among differentially expressed
#' genes using clusterProfiler::enrichGO().
#'
#' @param deg_results Results returned by run_deg().
#' @param ont Ontology category: "BP", "CC", "MF", or "ALL".
#'   Defaults to "BP" (Biological Process).
#' @param pvalue_cutoff P-value cutoff (default 0.05).
#' @param qvalue_cutoff Adjusted q-value cutoff (default 0.05).
#' @param p_adjust_method P-value adjustment method (default "BH").
#'
#' @return An enrichResult object containing enriched GO terms.
#'
#' @export
run_go_enrichment <- function(deg_results,
                              ont = "BP",
                              pvalue_cutoff = 0.05,
                              qvalue_cutoff = 0.05,
                              p_adjust_method = "BH") {

  if (!is.list(deg_results) ||
      !all(c("all", "degs") %in% names(deg_results))) {
    stop("deg_results must be the list returned by run_deg().")
  }

  if (!all(c("gene") %in% names(deg_results$all)) ||
      !all(c("gene") %in% names(deg_results$degs))) {
    stop("Both result tables must contain a 'gene' column.")
  }

  valid_ontologies <- c("BP", "CC", "MF", "ALL")

  if (!ont %in% valid_ontologies) {
    stop("ont must be BP, CC, MF or ALL.")
  }

  genes <- unique(na.omit(deg_results$degs$gene))
  universe <- unique(na.omit(deg_results$all$gene))

  genes <- intersect(genes, universe)

  if (length(genes) == 0) {
    stop("No valid differentially expressed genes were found.")
  }

  result <- clusterProfiler::enrichGO(
    gene = genes,
    universe = universe,
    OrgDb = org.Hs.eg.db::org.Hs.eg.db,
    keyType = "SYMBOL",
    ont = ont,
    pAdjustMethod = p_adjust_method,
    pvalueCutoff = pvalue_cutoff,
    qvalueCutoff = qvalue_cutoff,
    readable = TRUE
  )

  return(result)
}


#' Perform KEGG pathway over-representation analysis
#'
#' @description
#' Identifies enriched KEGG pathways among differentially expressed
#' genes. Gene symbols are converted to Entrez IDs using clusterProfiler::bitr()
#' before enrichment analysis.
#'
#' @param deg_results Results returned by run_deg().
#' @param organism KEGG organism code (default "hsa" for human).
#' @param pvalue_cutoff P-value cutoff (default 0.05).
#' @param p_adjust_method P-value adjustment method (default "BH").
#'
#' @return An enrichResult object containing enriched KEGG pathways.
#'
#' @export
run_kegg_enrichment <- function(deg_results,
                                organism = "hsa",
                                pvalue_cutoff = 0.05,
                                p_adjust_method = "BH") {

  if (!is.list(deg_results) ||
      !all(c("all", "degs") %in% names(deg_results))) {
    stop("deg_results must be the list returned by run_deg().")
  }

  if (!all(c("gene") %in% names(deg_results$all)) ||
      !all(c("gene") %in% names(deg_results$degs))) {
    stop("Both result tables must contain a 'gene' column.")
  }

  genes <- unique(na.omit(deg_results$degs$gene))
  universe <- unique(na.omit(deg_results$all$gene))

  genes <- intersect(genes, universe)

  if (length(genes) == 0) {
    stop("No valid differentially expressed genes were found.")
  }

  # Convert significant gene symbols to Entrez IDs
  gene_mapping <- clusterProfiler::bitr(
    genes,
    fromType = "SYMBOL",
    toType = "ENTREZID",
    OrgDb = org.Hs.eg.db::org.Hs.eg.db
  )

  # Convert all tested genes to Entrez IDs for the background
  universe_mapping <- clusterProfiler::bitr(
    universe,
    fromType = "SYMBOL",
    toType = "ENTREZID",
    OrgDb = org.Hs.eg.db::org.Hs.eg.db
  )

  if (is.null(gene_mapping) || nrow(gene_mapping) == 0) {
    stop("No differentially expressed genes could be mapped to Entrez IDs.")
  }

  if (is.null(universe_mapping) || nrow(universe_mapping) == 0) {
    stop("No background genes could be mapped to Entrez IDs.")
  }

  entrez_genes <- unique(gene_mapping$ENTREZID)
  entrez_universe <- unique(universe_mapping$ENTREZID)

  # Ensure foreground genes are included in the background
  entrez_genes <- intersect(entrez_genes, entrez_universe)

  if (length(entrez_genes) == 0) {
    stop("No mapped foreground genes overlap with the background.")
  }

  message(
    length(entrez_genes),
    " differentially expressed genes mapped to Entrez IDs."
  )

  result <- clusterProfiler::enrichKEGG(
    gene = entrez_genes,
    universe = entrez_universe,
    organism = organism,
    keyType = "ncbi-geneid",
    pvalueCutoff = pvalue_cutoff,
    pAdjustMethod = p_adjust_method
  )

  return(result)
}
