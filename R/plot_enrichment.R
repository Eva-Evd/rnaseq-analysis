#' Plot enriched GO terms
#'
#' @description
#' Creates a dot plot of enriched Gene Ontology terms.
#'
#' @param go_results Results returned by run_go_enrichment().
#' @param show_category Number of GO terms to display.
#'
#' @return A dot plot, or NULL if no enriched terms are available.
#'
#' @export
plot_go_dotplot <- function(go_results, show_category = 20) {

  if (is.null(go_results) || nrow(as.data.frame(go_results)) == 0) {
    warning("No enriched GO terms available to plot.")
    return(NULL)
  }

  enrichplot::dotplot(
    go_results,
    showCategory = show_category,
    title = "GO Biological Process Enrichment"
  )
}


#' Plot enriched KEGG pathways
#'
#' @description
#' Creates a dot plot of enriched KEGG pathways.
#'
#' @param kegg_results Results returned by run_kegg_enrichment().
#' @param show_category Number of pathways to display.
#'
#' @return A dot plot, or NULL if no enriched pathways are available.
#'
#' @export
plot_kegg_dotplot <- function(kegg_results, show_category = 20) {

  if (is.null(kegg_results) || nrow(as.data.frame(kegg_results)) == 0) {
    warning("No enriched KEGG pathways available to plot.")
    return(NULL)
  }

  enrichplot::dotplot(
    kegg_results,
    showCategory = show_category,
    title = "KEGG Pathway Enrichment"
  )
}


#' Plot a gene-concept network for GO enrichment
#'
#' @description
#' Shows the relationships between genes and enriched GO terms.
#'
#' @param go_results Results returned by run_go_enrichment().
#' @param show_category Number of GO terms to display.
#'
#' @return A gene-concept network plot, or NULL if no terms are available.
#'
#' @export
plot_go_cnet <- function(go_results, show_category = 5) {
  if (is.null(go_results) || nrow(as.data.frame(go_results)) == 0) {
    warning("No enriched GO terms available for a network plot.")
    return(NULL)
  }

  enrichplot::cnetplot(
    go_results,
    showCategory = show_category,
    circular = FALSE
  )
}


#' Plot GO term similarity tree
#'
#' @description
#' Calculates pairwise GO term similarity and creates a tree plot.
#'
#' @param go_results Results returned by run_go_enrichment().
#' @param show_category Number of GO terms to display.
#'
#' @return A tree plot, or NULL if no enriched terms are available.
#'
#' @export
plot_go_tree <- function(go_results, show_category = 20) {

  if (is.null(go_results) || nrow(as.data.frame(go_results)) == 0) {
    warning("No enriched GO terms available for a tree plot.")
    return(NULL)
  }

  if (nrow(as.data.frame(go_results)) < 2) {
    warning("At least two enriched GO terms are required for a tree plot.")
    return(NULL)
  }

  similarity_results <- enrichplot::pairwise_termsim(go_results)

  enrichplot::treeplot(
    similarity_results,
    showCategory = show_category
  )
}
