\name{plot_kegg_dotplot}
\alias{plot_kegg_dotplot}
\title{Plot Enriched KEGG Pathways}
\description{
Creates a dot plot of enriched KEGG pathways.
}
\usage{
plot_kegg_dotplot(kegg_results, show_category = 20)
}
\arguments{
  \item{kegg_results}{Results returned by \code{run_kegg_enrichment()}.}
  \item{show_category}{Number of pathways to display. Defaults to 20.}
}
\value{
A dot plot, or NULL if no enriched pathways are available.
}
