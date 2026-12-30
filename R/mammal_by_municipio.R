#' mammal_by_municipio Dataset
#'
#' The mammal_by_municipio dataset comprises a data frame containing information
#' regarding mammal species by municipios documented in Colombia, sourced checked by
#' Andres Felipe Suárez-Castro and complemented by Karol Aguilar-Rios using `GBIF` data.  
#' 
#' This dataset is preliminary and may contain errors to be fixed in a new version.  
#' 
#' This data frame contains species names, and municipality names coded as:
#' 1 if the species is present in that municipio and NA if have not been recorder there.
#' The first column holds the species names and the remaining 1119 columns are
#' municipios. Municipio names keep their tildes (e.g. "Mirití-Paraná"), and
#' duplicated municipio names are disambiguated with a "...N" suffix. The data
#' cover 553 species, of which 306 have at least one municipio record.
#'  
#'
#' @format A data frame with 553 rows and 1120 columns. The first column,
#'   `Binomial`, holds the scientific name of the species. The remaining 1119
#'   columns are named after the municipios and hold 1 when the species has been
#'   recorded in that municipio and NA otherwise.
#'
#'
#' @examples
#' library (mammalcol)
#' head (mammal_by_municipio)
#'
#' @details This dataset is designed to provide users with comprehensive
#' information about the mammal species found in each municipio of Colombia, 
#' as documented by Ramírez-Chaves 2021. The data set is organized for easy 
#' access and utilization within the R environment.
#'
#' @seealso
#' For more information about the "mammalcol" package and the data sources, visit
#' the package's GitHub repository: \url{https://github.com/dlizcano/mammalcol}
#'
#' @references
#' The dataset is cmplements the "List of the Mammals of Colombia" by:
#' Ramírez-Chaves H E, Leuro Robles N G, Castaño Rivera A, Morales-Martínez D M, 
#' Suárez Castro A F, Rodríguez-Posada M E, Zurc D, Concha Osbahr D C, Trujillo A, 
#' Noguera Urbano E A, Pantoja Peña G E, González Maya J F, Pérez Torres J, 
#' Mantilla Meluk H, López Castañeda C, Velásquez Valencia A, Zárrate Charry D (2024): 
#' Mamíferos de Colombia. v1.14. Sociedad Colombiana de Mastozoología. Dataset/Checklist
#' \href{https://ipt.biodiversidad.co/sib/resource?r=mamiferos_col#anchor-citation}{SiB Colombia}
#' 
#' @author
#' Data compilation: Andres Felipe Suárez-Castro, and Karol Aguilar-Rios, Package implementation: Diego J. Lizcano
#'
"mammal_by_municipio"


