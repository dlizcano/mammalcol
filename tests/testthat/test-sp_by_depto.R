test_that("sp_by_depto() matches whole departamento names, not substrings", {
  res <- sp_by_depto("Cauca", type = "any")

  # every returned locality must contain Cauca as a whole token
  tokens <- lapply(strsplit(res$locality, "\\|"), trimws)
  expect_true(all(vapply(tokens, function(tok) "Cauca" %in% tok, logical(1))))

  # species recorded only in Valle del Cauca must not be returned for Cauca
  expect_false("Mirounga leonina" %in% res$scientificName)
})

test_that("sp_by_depto(type = 'any') returns the expected number of species", {
  res <- sp_by_depto("Cauca", type = "any")
  expect_equal(nrow(res), 244L)
  expect_equal(
    names(res),
    c("scientificName", "family", "order", "locality")
  )
})

test_that("sp_by_depto(type = 'all') does not depend on locality order", {
  res <- sp_by_depto(c("Meta", "Cundinamarca"), type = "all")
  expect_equal(nrow(res), 96L)

  res2 <- sp_by_depto(c("Chocó", "Antioquia"), type = "all")
  expect_equal(nrow(res2), 165L)

  # order of the input vector must not change the result
  res_rev <- sp_by_depto(c("Antioquia", "Chocó"), type = "all")
  expect_equal(
    sort(res2$scientificName),
    sort(res_rev$scientificName)
  )
})

test_that("sp_by_depto(type = 'only') works with more than one departamento", {
  res <- sp_by_depto(c("Arauca", "Norte de Santander"), type = "only")
  expect_equal(nrow(res), 1L)
  expect_equal(res$scientificName, "Proechimys guairae")

  res_one <- sp_by_depto("Norte de Santander", type = "only")
  expect_equal(res_one$scientificName, "Chilomys fumeus")
})

test_that("sp_by_depto() filters by taxa (order)", {
  res <- sp_by_depto(c("Arauca", "Norte de Santander"), type = "all")
  bats <- sp_by_depto(c("Arauca", "Norte de Santander"), type = "all", taxa = "Chiroptera")
  expect_true(all(bats$order == "Chiroptera"))
  expect_lte(nrow(bats), nrow(res))
})

test_that("sp_by_depto() returns an empty data frame when nothing matches", {
  res <- sp_by_depto("Arauca", taxa = "Proboscidea")
  expect_s3_class(res, "data.frame")
  expect_equal(nrow(res), 0L)
  expect_equal(
    names(res),
    c("scientificName", "family", "order", "locality")
  )
})

test_that("sp_by_depto() errors on unknown departamento names", {
  expect_error(sp_by_depto("Cauca del Norte"), "Unknown departamento")
  expect_error(sp_by_depto(character(0)), "at least one Colombian Departamento")
  expect_error(sp_by_depto(NA_character_), "Unknown departamento")
})
