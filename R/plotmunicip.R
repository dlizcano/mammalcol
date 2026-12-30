
#' Plot a map for one species of the List of the Mammals of Colombia by Minicipios
#'
#' This function retrieve the locality data for one species in
#' the mammalcol pacakage dataset, and returns a map using ggplot2 of the 
#' minicipios where the species has been recorded. 
#' 
#' This function is still experimental and under construction.  
#' 
#' This function download a municipio map from gadm under the hood.
#'     
#'
#' The function does not allows fuzzy matching, so the specie name should be correct. 
#' It is advised to run first the search_mammalcol function.
#'
#' @param species A character string containing the name of one species present in 
#' Colombia to plot a map of presence by municipios
#' 
#' @param presence_color A single color (name or hex code) used to fill the
#' municipios where the species has been recorded. Defaults to "blue".
#'
#' @param absence_color A single color (name or hex code) used to fill the
#' municipios where the species has not been recorded. Defaults to "white".
#'
#'
#' @return A ggplot2 map for the species.
#'
#' @examples
#' library (mammalcol)
#' species <- "Tapirus pinchaque"
#' \donttest{
#' plotmunicip (species)
#' }
#'
#' @export
plotmunicip <- function(species, presence_color = "blue",
                        absence_color = "white") {
  locality <- NULL # Creates a local binding to pass check()
  NAME_2 <- NULL # Creates a local binding to pass check()
  legend = FALSE
  
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    utils::install.packages("ggplot2")
  }
  if (!requireNamespace("sf", quietly = TRUE)) {
    utils::install.packages("sf")
  }

  if (missing(species)) {
    stop("Argument species was not included")
  }

  if (!is.character(species)) {
    stop(paste0("Argument species must be a character, not ", class(species)))
  }

  if (!is.logical(legend)) {
    stop(paste0("Argument legend must be logical, not ", class(legend)))
  }

  check_color_arg(presence_color, "presence_color")
  check_color_arg(absence_color, "absence_color")

  # exact match on the species number, before downloading anything
  sp_id <- which(mammalcol::mammal_by_municipio$Binomial == species)
  if (length(sp_id) == 0) {
    stop(paste0("This species do not have enoug information to be ploted by ",
                "municipio: ", species, " is not in mammal_by_municipio. Make ",
                "sure you used the function search_mammalcol first."))
  }

  # column 1 is Binomial, the rest are municipios (1 = present, NA = absent)
  unos_na <- t(mammalcol::mammal_by_municipio[sp_id, -1]) # were sp is absent 
  unos <- rownames(unos_na)[which(!is.na(unos_na))] # were sp is present
  if (length(unos) == 0) {
    stop(paste0(species, " has no municipio records in mammal_by_municipio, ",
                "so it cannot be plotted by municipio."))
  }

  # require("ggplot2")
  # require("sf")

  # load("data/colmap.rda")
  # load("data/taxon.rda")

  # data(mammalcol::taxon)
  # data(mammalcol::colmap)

  # get municipio map
  colmap_m <- geodata::gadm('COL', level = 2, path = tempdir())
  if (is.null(colmap_m)) {
    stop(paste0("Could not download the municipio map from GADM. ",
                "Check your internet connection and try again."))
  }
  colmap_m <- sf::st_as_sf(colmap_m)
  
  municipios <- data.frame(Minicip = (colmap_m$NAME_2),
                           stringsAsFactors = FALSE)
  
  # To develop further, we need to match the municipios in mammalcol::mammal_by_municipio with the municipios in colmalp_m. This may require some string matching or cleaning to ensure that the names align correctly. For now, we will assume that the names match directly.
  # danta <- colmap_m |> filter(NAME_2 %in% unos)
  # mapview(danta)

  # named vector so colors are matched by municipio name, not by position
  fill_values <- stats::setNames(
    ifelse(municipios$Minicip %in% unos, presence_color, absence_color),
    municipios$Minicip
  )

  # make the map
  # if legend true
  if (legend == TRUE) {
    mapa <- ggplot2::ggplot(colmap_m) +
      ggplot2::geom_sf(ggplot2::aes(fill = NAME_2)) +
      ggplot2::scale_fill_manual(values = fill_values) +
      # ggtitle(taxon$scientificName[25]) + #species name number
      ggplot2::labs(subtitle = species) +
      ggplot2::theme(
        legend.position = "right", # location legend
        legend.title = ggplot2::element_blank(), # element_text(size=7),#,
        legend.text = ggplot2::element_text(size = 4, ), # text depto size
        plot.subtitle = ggplot2::element_text(face = "italic") # italica
      )
  } else { # if legend false
    mapa <- ggplot2::ggplot(colmap_m) +
      ggplot2::geom_sf(ggplot2::aes(fill = NAME_2), show.legend = FALSE) + # removes legend
      ggplot2::scale_fill_manual(values = fill_values) +
      # ggtitle(taxon$scientificName[25]) + #species name number
      ggplot2::labs(subtitle = species) +
      ggplot2::theme(plot.subtitle = ggplot2::element_text(face = "italic")) # italica
  }

  return(mapa)
} # end function
