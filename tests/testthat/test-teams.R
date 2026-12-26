test_that("2022 AL East team standings Rank values are accurate in Teams", {
  al_east_2022 <- subset(Teams, yearID == 2022L & lgID == "AL" & divID == "E")
  al_east_2022 <- al_east_2022[order(al_east_2022$W, decreasing = TRUE), ]

  expect_equal(
    as.character(al_east_2022$teamID),
    c("NYA", "TOR", "TBA", "BAL", "BOS")
  )
  expect_identical(al_east_2022$Rank, 1:5)
})
