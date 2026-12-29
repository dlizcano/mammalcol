test_that("multiplication works", {
  expect_equal(2 * 2, 4)
})

test_that("search_mammalcol handles species with multiple fuzzy neighbors", {
  res_marmosops <- search_mammalcol("Marmosops caucae")
  expect_equal(nrow(res_marmosops), 1)
  expect_equal(res_marmosops$scientificName, "Marmosops caucae")

  res_myotis <- search_mammalcol("Myotis caucensis")
  expect_equal(nrow(res_myotis), 1)
  expect_equal(res_myotis$scientificName, "Myotis caucensis")

  res_typo <- search_mammalcol("Marmosops cauca")
  expect_equal(nrow(res_typo), 1)
  expect_equal(res_typo$scientificName, "Marmosops caucae")
})

test_that("search_mammalcol resolves all taxon species without error", {
  res_all <- search_mammalcol(mammalcol::taxon$scientificName)
  expect_equal(nrow(res_all), nrow(mammalcol::taxon))
  expect_equal(res_all$scientificName, mammalcol::taxon$scientificName)
})
