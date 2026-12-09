\name{run_go_enrichment}
\alias{run_go_enrichment}
\title{Perform Gene Ontology Over-Representation Analysis}
\description{
Identifies enriched Gene Ontology terms among differentially expressed
genes using clusterProfiler.
}
\usage{
run_go_enrichment(deg_results, ont = "BP", pvalue_cutoff = 0.05,
  qvalue_cutoff = 0.05, p_adjust_method = "BH")
}
\arguments{
  \item{deg_results}{Results returned by \code{run_deg()}.}
  \item{ont}{Ontology category: \code{"BP"}, \code{"CC"}, \code{"MF"},
  or \code{"ALL"}. Defaults to \code{"BP"}.}
  \item{pvalue_cutoff}{P-value cutoff. Defaults to 0.05.}
  \item{qvalue_cutoff}{Adjusted q-value cutoff. Defaults to 0.05.}
  \item{p_adjust_method}{P-value adjustment method. Defaults to
  \code{"BH"}.}
}
\value{
An enrichResult object containing enriched GO terms.
}
