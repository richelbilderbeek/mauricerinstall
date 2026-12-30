test_that("creates the folder", {
  home_folder <- tempfile()
  pkgs_folder <- create_beast2_pkgs_folder(
    beast2_version = "2.6.0",
    home_folder = home_folder,
    os = "unix"
  )
  expect_equal(pkgs_folder, file.path(home_folder, ".beast", "2.6"))
  expect_true(dir.exists(pkgs_folder))

  # Creating it again is fine
  expect_silent(
    create_beast2_pkgs_folder(
      beast2_version = "2.6.0",
      home_folder = home_folder,
      os = "unix"
    )
  )
  unlink(home_folder, recursive = TRUE)
})

test_that("each operating system has its own folder", {
  home_folder <- tempfile()
  expect_equal(
    create_beast2_pkgs_folder("2.7.7", home_folder = home_folder, os = "mac"),
    file.path(home_folder, "Library", "Application Support", "BEAST", "2.7")
  )
  expect_equal(
    create_beast2_pkgs_folder("2.7.7", home_folder = home_folder, os = "win"),
    file.path(home_folder, "BEAST", "2.7")
  )
  unlink(home_folder, recursive = TRUE)
})

test_that("invalid version", {
  expect_error(
    create_beast2_pkgs_folder("nonsense", home_folder = tempfile()),
    "Invalid 'beast2_version': 'nonsense'"
  )
})
