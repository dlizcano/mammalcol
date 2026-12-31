# mammalcol 0.3.2
*  fix many typos in documentation and DOI added to citation.

# mammalcol 0.3.1

*  `mammalmap()` gains `presence_color` and `absence_color` arguments so the color of the departamentos with records is no longer hard-coded to blue. Colors are now matched to departamento names instead of by position.
*  `plotmunicip()` gains the same `presence_color` and `absence_color` arguments, and is now exported.
*  `plotmunicip()` gains an `sf` argument. With `sf = TRUE` it returns the `sf` object of the municipios where the species has been recorded instead of a ggplot2 map.
*  `plotmunicip()` now accepts any species present in `mammal_by_municipio`, not only the first row of that table, matches the species name exactly, and stops with a clear message when a species has no municipio records or when the GADM map cannot be downloaded.
*  New exported dataset `mammal_by_municipio` (replaces the internal `mammal_by_municip`).
*  fix bug in match whole departamento names in sp_by_depto()
*  Merge pull request #16 from M-Colley/agy/fix-15. Select closest taxon match in search_mammalcol when multiple fuzzy matches exist.

# mammalcol 0.3.0

*  New functions to: map species by municipio (experimental)
*  Added Karol Aguilar-Rios as author and contributor.

# mammalcol 0.2.9

*  Undirected quotation marks in the description text. `mammalcol` --> 'mammalcol'

# mammalcol 0.2.7

* Submission to CRAN fixing notes

# mammalcol 0.2.6

* Submission to CRAN fixing notes

# mammalcol 0.2.5

* Initial submission to CRAN 

# mammalcol 0.2.4

* new functions to: Validate mammal species distribution data based on geographic coordinates.

# mammalcol 0.2.3

* fix bug in data loading

# mammalcol 0.2.2

* Several typos were corrected in the distribution table.    
* Added Baltazar González as author and Andres F. Suárez-Castro as contributor.

# mammalcol 0.2.1

* Added a new option to the function mammalmap() to retrieve the ggplot object and select if you want the legend or not, as suggested by Baltazar González.
* Some typos corrected.
* Contributors Baltazar González and Alejandra Bonilla-Sánchez added.


# mammalcol 0.2.0

* Added sp_by_depto() function

# mammalcol 0.1.0

* Initial CRAN submission.
* Added vignettes
* Added search_mammalcol() function
* Added mammalmap() function

