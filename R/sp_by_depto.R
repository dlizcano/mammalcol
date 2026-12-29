#' Mammal occurrence by departamento
#'
#' Find the mammal species that occur in a given departamento of Colombia.
#'
#' The `locality` column stores departamentos as a `"|"`-separated string.
#' Matching is done on whole departamento names (tokens), so `"Cauca"` does not
#' match `"Valle del Cauca"` and results do not depend on the order in which the
#' departamento names appear in `locality`.
#'
#' @param states a character vector with one or more departamento names. Names
#'   must match the departamento names in the `colmap` dataset
#'   (`unique(mammalcol::colmap$NAME_1)`, e.g. `"Bogotá D.C."`). Unknown names
#'   raise an error.
#' @param type type of matching to be used. \code{any} will return the mammal species that
#'   occur in any of the passed \code{states}. \code{only} matches mammal species that
#'   occur only in all provided (no more, no less) \code{states} and \code{all} matches
#'   mammal species that occur at least in all \code{states} passed. See examples.
#' @param taxa optional character vector with one or more order names to restrict
#'   the search (e.g. `"Chiroptera"`).
#'
#' @return a data frame with columns `scientificName`, `family`, `order` and
#'   `locality`, one row per matching species. The data frame has zero rows when
#'   no species match.
#'
#' @examples
#'
#' library (mammalcol)
#'
#' occ.any <- sp_by_depto(c("Arauca", "Norte de Santander"), type = "any")
#' occ.only <- sp_by_depto(c("Norte de Santander"), type = "only")
#' occ.all <- sp_by_depto(c("Arauca", "Norte de Santander"), type = "all")
#' occ.taxa <- sp_by_depto(c("Arauca", "Norte de Santander"), type = "all", taxa = "Chiroptera")
#'
#' head(occ.any)
#' head(occ.only)
#' head(occ.all)
#' head(occ.taxa)
#'
#'
#' @export
sp_by_depto <- function(states, type = c("any", "only", "all"), taxa = NULL) {
  type <- match.arg(type)

  if (is.factor(states)) {
    states <- as.character(states)
  }
  if (!is.character(states) || length(states) == 0) {
    stop("Please provide at least one Colombian Departamento in `states`")
  }

  # drop duplicated/empty names and surrounding white space
  states <- unique(trimws(states))
  states <- states[nzchar(states)]
  if (length(states) == 0) {
    stop("Please provide at least one Colombian Departamento in `states`")
  }

  # validate departamento names against the map to fail loudly on typos
  known <- unique(mammalcol::colmap$NAME_1)
  unknown <- setdiff(states, known)
  if (length(unknown) > 0) {
    stop(
      "Unknown departamento name(s): ", paste(unknown, collapse = ", "),
      ". Valid names are in unique(mammalcol::colmap$NAME_1)."
    )
  }

  # split the "|" separated locality strings into departamento tokens
  locality_tokens <- lapply(
    strsplit(mammalcol::distribution$locality, "\\|"),
    trimws
  )

  keep <- switch(
    type,
    any = vapply(locality_tokens, function(tok) any(states %in% tok), logical(1)),
    only = vapply(locality_tokens, function(tok) setequal(tok, states), logical(1)),
    all = vapply(locality_tokens, function(tok) all(states %in% tok), logical(1))
  )

  res <- mammalcol::distribution[keep, c("id", "locality"), drop = FALSE]

  taxon_cols <- c("scientificName", "family", "order", "id")
  tax <- mammalcol::taxon[, taxon_cols, drop = FALSE]
  if (!is.null(taxa)) {
    tax <- tax[tax$order %in% taxa, , drop = FALSE]
  }

  out <- merge(tax, res, by = "id")
  out <- out[, c("scientificName", "family", "order", "locality"), drop = FALSE]
  out
}
