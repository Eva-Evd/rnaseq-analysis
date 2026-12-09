\name{plot_go_dotplot}
\alias{plot_go_dotplot}
\title{Plot Enriched GO Terms}
\description{
Creates a dot plot of enriched Gene Ontology terms.
}
\usage{
plot_go_dotplot(go_results, show_category = 20)
}
\arguments{
  \item{go_results}{Results returned by \code{run_go_enrichment()}.}
  \item{show_category}{Number of GO terms to display. Defaults to 20.}
}
\value{
A dot plot, or NULL if no enriched terms are available.
}
