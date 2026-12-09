\name{export_results}
\alias{export_results}
\title{Export Analysis Results to Excel}
\description{
Saves differential expression results and optional GO and KEGG enrichment
results in separate worksheets of an Excel workbook.
}
\usage{
export_results(deg_results, go_results = NULL, kegg_results = NULL,
  file = "rnaseq_enrichment_results.xlsx")
}
\arguments{
  \item{deg_results}{Results returned by \code{run_deg()}.}
  \item{go_results}{Optional GO enrichment result.}
  \item{kegg_results}{Optional KEGG enrichment result.}
  \item{file}{Path for the output Excel file.}
}
\value{
The path to the saved Excel file. The function also writes the workbook
to disk.
}
