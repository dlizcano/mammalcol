
###################################
# Populate occurrence by Municipio
###################################

# create matrix
# library (mammalcol)
library(rgbif)
library(sf)
library(geodata)
library(rgbif)
library(mapview)
library(tidyverse)

# get the map
munimapcol <- sf::st_as_sf(gadm(country="COL", level=2, path=tempdir()))
mammal_by_municipio <- matrix(0, 553, 1119) # create empty matrix
# put manes
colnames(mammal_by_municipio) <- munimapcol$NAME_2
rownames(mammal_by_municipio) <- mammalcol::taxon$scientificName
#view(mammal_by_municipio)

# Define species number
sp_number <- 21
#### Go species by species
print(mammalcol::taxon$scientificName[sp_number]) 
species_to_search <- mammalcol::taxon$scientificName[sp_number] # Mazama gouazoubira murelia


# Descargar datos de ocurrencia de GBIF para esta especie; Este proceso puede tomar tiempo si existen muchos puntos!


gbif_data_sp1 <- occ_search(scientificName = species_to_search, 
                            hasCoordinate = TRUE, 
                            country = "CO",
                            limit =20000)
#view(gbif_data_sp1$data)


#gbif_data_sp1$meta$count

#get # of records
records_found <- gbif_data_sp1$meta$count

#HAY recorded by?
recorded<- "recordedBy" %in% colnames(gbif_data_sp1$data)


if (records_found == 0) {
  print("No hay registros se va a sumar una fila de 0")
  row <- as.data.frame(t(mammal_by_municipio[sp_number,]))# define row to add
  colnames(row) <- colnames(mammal_by_municipio)
  rownames(row) <- mammalcol::taxon$scientificName[sp_number]# add rowname
  # Append to table
  write.table(row, file = "C:/Users/karol/Documents/Académico/Mammalcol/TABLA_BASE.csv", 
              sep = ",",
              append = TRUE, 
              quote = FALSE,
              col.names = FALSE, 
              row.names = TRUE)
  rm(mammal_by_municipio)
  
} else {
  if (recorded==FALSE){
    print("No hay registros con un IDENTIFICADOR, se va a sumar una fila de 0")
    row <- as.data.frame(t(mammal_by_municipio[sp_number,]))# define row to add
    colnames(row) <- colnames(mammal_by_municipio)
    rownames(row) <- mammalcol::taxon$scientificName[sp_number]# add rowname
    # Append to table
    write.table(row, file = "C:/Users/karol/Documents/Académico/Mammalcol/TABLA_BASE.csv", 
                sep = ",",
                append = TRUE, 
                quote = FALSE,
                col.names = FALSE, 
                row.names = TRUE)
    rm(mammal_by_municipio)
  } else {
    print("Sí hay registros con identificador continua corriendo el código")
}}


  
#tabla_prueba<- read.csv("C:/Users/karol/Documents/Académico/Mammalcol/TABLA_BASE.csv", header =TRUE, sep= ",")
#View((tabla_prueba))



# crear una tabla con los datos descargados:
dat_sp1 <- gbif_data_sp1$data |> select(scientificName,
                                        decimalLatitude,
                                        decimalLongitude,
                                        #projectId,
                                        basisOfRecord,
                                        acceptedScientificName,
                                        species,
                                        year,
                                        identifier,
                                        collectionCode,
                                        recordedBy
                                        
)|>filter(recordedBy!="NA")

##|>filter(year!="1959")|>filter(year!="1966")
##|>filter(year!="1967")|> 
##  filter(year!="1940")|>
##  filter(recordedBy!="K.von Sneidern")
#filter(recordedBy!="smiley_beaver")
#filter(recordedBy!="carolina23_")
## remove this point
#filter(recordedBy!="User 21111") #|> 
#filter(recordedBy!="Marco Aarón Villegas") #|> 
#filter(recordedBy!="K. von Sneidern")|> 
#filter(recordedBy!="L. B. Radinsky")

#remove extra points by number
#dat_sp1 <- dat_sp1[-c(2172),]

# define CRS
projlatlon <- "+proj=longlat +datum=WGS84 +no_defs +ellps=WGS84 +towgs84=0,0,0"
# convert table to a sf
sp_sf <- st_as_sf(x = dat_sp1,
                  coords = c("decimalLongitude",
                             "decimalLatitude"),
                  crs = projlatlon)

#view(sp_sf)

# view in map
mapview(sp_sf, zcol="acceptedScientificName", alpha = 0)

######
# Find which polygon the point intersects
intersection_result <- unlist(st_intersects(sp_sf, munimapcol))
# fill the table 
mammal_by_municipio[sp_number,intersection_result] <- 1 # write 1 on those municip


# write data to a sample.csv file
# write.table((mammal_by_municipio[1:15,]), 
#             row.names = TRUE,
#             col.names = TRUE,
#             sep=",",
#             file = "C:/tmp/mammal_by_municipio.csv") 

###############
# Append a row to the CSV file already composed
# writing row in the csv file
row <- as.data.frame(t(mammal_by_municipio[sp_number,]))# define row to add
rownames(row) <- mammalcol::taxon$scientificName[sp_number]# add rowname
# Append to table
write.table(row, file = "C:/Users/karol/Documents/Académico/Mammalcol/TABLA_BASE.csv", 
            sep = ",",
            append = TRUE, 
            quote = FALSE,
            col.names = FALSE, 
            row.names = TRUE)

tablaf<- read.csv("C:/Users/karol/Documents/Académico/Mammalcol/TABLA_BASE.csv", header =TRUE, sep= ",")
rm(mammal_by_municipio)
view(tablaf)



#PARA BORRAR LA ÚTLIMA FILA

#tablaf <- read.csv(
#   "C:/Users/karol/Documents/Académico/Mammalcol/mammal_by_municipio.csv",
#   header = TRUE,
#   sep = ",",
#   row.names = 1
# )
# 
# # 3) Borrar la ÚLTIMA fila
# tablaf <- tablaf[-nrow(tablaf), ]
# 
# # 4) Guardar el CSV YA SIN la última fila
# write.table(
#   tablaf,
#   file = "C:/Users/karol/Documents/Académico/Mammalcol/mammal_by_municipio.csv",
#   sep = ",",
#   quote = FALSE,
#   col.names = TRUE,
#   row.names = TRUE
# )

