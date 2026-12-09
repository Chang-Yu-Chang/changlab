# Writes _variables.yml with "last updated" dates used in the footer and Join Us page.
# A file with uncommitted changes counts as updated today; otherwise its last commit date is used.
last_updated <- function(path = NULL) {
  args <- c("log", "-1", "--format=%cs")
  if (!is.null(path)) args <- c(args, "--", path)
  committed <- suppressWarnings(system2("git", args, stdout = TRUE, stderr = FALSE))
  dirty_args <- c("status", "--porcelain")
  if (!is.null(path)) dirty_args <- c(dirty_args, "--", path)
  dirty <- suppressWarnings(system2("git", dirty_args, stdout = TRUE, stderr = FALSE))
  dirty <- dirty[!grepl("_site/|\\.quarto/|_variables\\.yml", dirty)]
  if (length(dirty) > 0 || length(committed) == 0) return(format(Sys.Date(), "%Y-%m-%d"))
  committed[1]
}
writeLines(c(
  sprintf('site_updated: "%s"', last_updated()),
  sprintf('join_updated: "%s"', last_updated("join.qmd"))
), "_variables.yml")
