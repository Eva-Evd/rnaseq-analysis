\name{plot_go_tree}
\alias{plot_go_tree}
\title{Plot GO Term Similarity Tree}
\description{
Calculates pairwise GO term similarity and creates a tree plot.
}
\usage{
plot_go_tree(go_results, show_category = 20)
}
\arguments{
  \item{go_results}{Results returned by \code{run_go_enrichment()}.}
  \item{show_category}{Number of GO terms to display. Defaults to 20.}
}
\value{
A tree plot, or NULL if no enriched terms are available.
}
