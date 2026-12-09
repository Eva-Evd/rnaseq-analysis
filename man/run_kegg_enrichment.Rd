\name{run_kegg_enrichment}
\alias{run_kegg_enrichment}
\title{Perform KEGG Pathway Over-Representation Analysis}
\description{
Identifies enriched KEGG pathways among differentially expressed genes.
Gene symbols are converted to Entrez IDs before enrichment analysis.
}
\usage{
run_kegg_enrichment(deg_results, organism = "hsa",
  pvalue_cutoff = 0.05, p_adjust_method = "BH")
}
\arguments{
  \item{deg_results}{Results returned by \code{run_deg()}.}
  \item{organism}{KEGG organism code. Defaults to \code{"hsa"} for human.}
  \item{pvalue_cutoff}{P-value cutoff. Defaults to 0.05.}
  \item{p_adjust_method}{P-value adjustment method. Defaults to
  \code{"BH"}.}
}
\value{
An enrichResult object containing enriched KEGG pathways.
}
