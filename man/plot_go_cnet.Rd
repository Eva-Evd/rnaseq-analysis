\name{plot_go_cnet}
\alias{plot_go_cnet}
\title{Plot a Gene-Concept Network for GO Enrichment}
\description{
Shows the relationships between genes and enriched GO terms.
}
\usage{
plot_go_cnet(go_results, show_category = 5)
}
\arguments{
  \item{go_results}{Results returned by \code{run_go_enrichment()}.}
  \item{show_category}{Number of GO terms to display. Defaults to 5.}
}
\value{
A gene-concept network plot, or NULL if no enriched terms are available.
}
