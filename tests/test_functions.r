# ============================================================
# rnaseqEnrichment - Diagnostic test script
# Run from the project root:
# Rscript tests/test_functions.r
# ============================================================

cat("\n====================================\n")
cat("rnaseqEnrichment DIAGNOSTICS\n")
cat("====================================\n\n")

# ------------------------------------------------------------
# 1. Load functions
# ------------------------------------------------------------

cat("1. LOADING FUNCTIONS\n")

source("R/import_data.R")
source("R/filter_genes.R")
source("R/differential_expression.R")
source("R/enrichment_analysis.R")
source("R/export_results.R")
source("R/plot_enrichment.R")

cat("Functions loaded.\n\n")

# ------------------------------------------------------------
# 2. Check packages
# ------------------------------------------------------------

cat("2. REQUIRED PACKAGES\n")

packages <- c(
  "edgeR",
  "clusterProfiler",
  "enrichplot",
  "org.Hs.eg.db",
  "openxlsx"
)

for (pkg in packages) {
  if (requireNamespace(pkg, quietly = TRUE)) {
    cat("PASS:", pkg, "-", as.character(packageVersion(pkg)), "\n")
  } else {
    cat("MISSING:", pkg, "\n")
  }
}

# ------------------------------------------------------------
# 3. Diagnostic helper
# ------------------------------------------------------------

run_step <- function(name, expression) {

  cat("\n------------------------------------\n")
  cat(name, "\n")
  cat("------------------------------------\n")

  warnings <- character()

  result <- tryCatch(
    withCallingHandlers(
      force(expression),
      warning = function(w) {
        warnings <<- c(warnings, conditionMessage(w))
        invokeRestart("muffleWarning")
      }
    ),
    error = function(e) {
      cat("ERROR:", conditionMessage(e), "\n")
      NULL
    }
  )

  if (length(warnings) > 0) {
    cat("\nWARNINGS:\n")
    for (w in unique(warnings)) {
      cat("-", w, "\n")
    }
  }

  if (!is.null(result)) {
    cat("\nClass:\n")
    print(class(result))

    cat("\nStructure:\n")
    str(result, max.level = 1)
  } else {
    cat("\nNo result returned.\n")
  }

  result
}

# ------------------------------------------------------------
# 4. Check input files
# ------------------------------------------------------------

cat("\n3. INPUT FILES\n")

counts_file <- "data/E-MTAB-2523.counts.txt"
sample_file <- "data/E-MTAB-2523_sample table.txt"

cat("Counts file:", counts_file, "\n")
cat("Exists:", file.exists(counts_file), "\n")

cat("Sample file:", sample_file, "\n")
cat("Exists:", file.exists(sample_file), "\n")

if (!file.exists(counts_file) || !file.exists(sample_file)) {
  stop("Input files are missing. Check the data/ directory.")
}

# ------------------------------------------------------------
# 5. Import data
# ------------------------------------------------------------

data <- run_step(
  "4. DATA IMPORT",
  load_counts(counts_file, sample_file)
)

if (!is.null(data)) {

  cat("\nCounts dimensions:\n")
  print(dim(data$counts))

  cat("\nSample metadata dimensions:\n")
  print(dim(data$samples))

  cat("\nSample metadata:\n")
  print(data$samples)

  cat("\nCounts preview:\n")
  print(head(data$counts[, 1:min(4, ncol(data$counts))]))
}

# ------------------------------------------------------------
# 6. Filter genes
# ------------------------------------------------------------

filtered <- NULL

if (!is.null(data)) {
  filtered <- run_step(
    "5. GENE FILTERING",
    filter_counts(data, group_col = "disease")
  )
}

if (!is.null(filtered)) {
  cat("\nFiltered counts dimensions:\n")
  print(dim(filtered$counts))
}

# ------------------------------------------------------------
# 7. Differential expression
# ------------------------------------------------------------

deg_results <- NULL

if (!is.null(filtered)) {
  deg_results <- run_step(
    "6. DIFFERENTIAL EXPRESSION",
    run_deg(
      filtered,
      group_col = "disease",
      patient_col = "individual",
      ref_level = "normal",
      fdr = 0.05,
      lfc = 1
    )
  )
}

if (!is.null(deg_results)) {

  cat("\nAll genes:", nrow(deg_results$all), "\n")
  cat("Differentially expressed genes:", nrow(deg_results$degs), "\n")

  cat("\nTop DEGs:\n")
  print(head(deg_results$degs))
}

# ------------------------------------------------------------
# 8. GO enrichment
# ------------------------------------------------------------

go_results <- NULL

if (!is.null(deg_results)) {
  go_results <- run_step(
    "7. GO ENRICHMENT",
    run_go_enrichment(deg_results, ont = "BP")
  )
}

if (!is.null(go_results)) {

  go_table <- as.data.frame(go_results)

  cat("\nNumber of GO terms:", nrow(go_table), "\n")
  cat("\nTop GO terms:\n")
  print(head(go_table))
}

# ------------------------------------------------------------
# 9. KEGG enrichment
# ------------------------------------------------------------

kegg_results <- NULL

if (!is.null(deg_results)) {
  kegg_results <- run_step(
    "8. KEGG ENRICHMENT",
    run_kegg_enrichment(deg_results, organism = "hsa")
  )
}

if (!is.null(kegg_results)) {

  kegg_table <- as.data.frame(kegg_results)

  cat("\nNumber of KEGG pathways:", nrow(kegg_table), "\n")
  cat("\nTop KEGG pathways:\n")
  print(head(kegg_table))
}

# ------------------------------------------------------------
# 10. Excel export
# ------------------------------------------------------------

if (!is.null(deg_results)) {

  dir.create("results", showWarnings = FALSE)

  run_step(
    "9. EXCEL EXPORT",
    export_results(
      deg_results,
      go_results,
      kegg_results,
      file = "results/test_results.xlsx"
    )
  )

  if (file.exists("results/test_results.xlsx")) {
    cat("\nExcel file created successfully.\n")
    print(openxlsx::getSheetNames("results/test_results.xlsx"))
  }
}

# ------------------------------------------------------------
# 11. Plot diagnostics
# ------------------------------------------------------------

plot_dir <- "results/test_plots"
dir.create(plot_dir, recursive = TRUE, showWarnings = FALSE)

save_plot <- function(name, plot_object, width = 10, height = 8) {

  if (is.null(plot_object)) {
    cat("SKIPPED:", name, "- no plot returned.\n")
    return(invisible(NULL))
  }

  output <- file.path(plot_dir, name)

  tryCatch({
    pdf(output, width = width, height = height)
    print(plot_object)
    dev.off()

    cat("SAVED:", output, "\n")
  }, error = function(e) {
    if (dev.cur() > 1) dev.off()
    cat("PLOT ERROR:", name, "-", conditionMessage(e), "\n")
  })
}

if (!is.null(go_results)) {

  go_dot <- run_step(
    "10. GO DOTPLOT",
    plot_go_dotplot(go_results, show_category = 20)
  )

  save_plot("GO_dotplot.pdf", go_dot, 12, 10)


  go_cnet <- run_step(
    "11. GO CNETPLOT",
    plot_go_cnet(go_results, show_category = 5)
  )

  save_plot("GO_cnetplot.pdf", go_cnet, 16, 12)

  go_tree <- run_step(
    "12. GO TREEPLOT",
    plot_go_tree(go_results, show_category = 8)
  )

  save_plot("GO_treeplot.pdf", go_tree, 18, 14)
}

if (!is.null(kegg_results)) {

  kegg_dot <- run_step(
    "13. KEGG DOTPLOT",
    plot_kegg_dotplot(kegg_results, show_category = 20)
  )

  save_plot("KEGG_dotplot.pdf", kegg_dot, 14, 10)
}

# ------------------------------------------------------------
# 12. Output files
# ------------------------------------------------------------

cat("\n14. GENERATED PLOT FILES\n")

if (dir.exists(plot_dir)) {
  print(list.files(plot_dir, full.names = TRUE))
}

# ------------------------------------------------------------
# 13. Final summary
# ------------------------------------------------------------

cat("\n====================================\n")
cat("FINAL DIAGNOSTIC SUMMARY\n")
cat("====================================\n")

if (!is.null(data)) {
  cat("Imported genes:", nrow(data$counts), "\n")
  cat("Imported samples:", ncol(data$counts), "\n")
}

if (!is.null(filtered)) {
  cat("Genes after filtering:", nrow(filtered$counts), "\n")
}

if (!is.null(deg_results)) {
  cat("Total DEGs:", nrow(deg_results$degs), "\n")
}

if (!is.null(go_results)) {
  cat("GO terms:", nrow(as.data.frame(go_results)), "\n")
}

if (!is.null(kegg_results)) {
  cat("KEGG pathways:", nrow(as.data.frame(kegg_results)), "\n")
}

cat("\nR version:\n")
print(R.version.string)

cat("\nSession information:\n")
print(sessionInfo())

cat("\n====================================\n")
cat("DIAGNOSTICS FINISHED\n")
cat("====================================\n")