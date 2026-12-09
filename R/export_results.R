#' Export differential expression and enrichment results to Excel
#'
#' @description
#' Saves differential expression results and optional GO and KEGG
#' enrichment results in separate worksheets.
#'
#' @param deg_results Results returned by run_deg().
#' @param go_results Optional GO enrichment result.
#' @param kegg_results Optional KEGG enrichment result.
#' @param file Output Excel file path.
#'
#' @return The path to the saved Excel file.
#'
#' @export
export_results <- function(deg_results,
                           go_results = NULL,
                           kegg_results = NULL,
                           file = "rnaseq_enrichment_results.xlsx") {

  if (!is.list(deg_results) ||
      !all(c("all", "degs") %in% names(deg_results))) {
    stop("deg_results must be the list returned by run_deg().")
  }

  if (!all(c("gene") %in% names(deg_results$all)) ||
      !all(c("gene") %in% names(deg_results$degs))) {
    stop("Both differential expression tables must contain a gene column.")
  }

  workbook <- openxlsx::createWorkbook()

  openxlsx::addWorksheet(workbook, "All_genes")
  openxlsx::writeData(workbook, "All_genes", deg_results$all)

  openxlsx::addWorksheet(workbook, "DEGs")
  openxlsx::writeData(workbook, "DEGs", deg_results$degs)

  if (!is.null(go_results)) {
    openxlsx::addWorksheet(workbook, "GO_enrichment")
    openxlsx::writeData(
      workbook,
      "GO_enrichment",
      as.data.frame(go_results)
    )
  }

  if (!is.null(kegg_results)) {
    openxlsx::addWorksheet(workbook, "KEGG_enrichment")
    openxlsx::writeData(
      workbook,
      "KEGG_enrichment",
      as.data.frame(kegg_results)
    )
  }

  openxlsx::saveWorkbook(workbook, file, overwrite = TRUE)

  message("Results saved to: ", normalizePath(file))

  invisible(file)
}
