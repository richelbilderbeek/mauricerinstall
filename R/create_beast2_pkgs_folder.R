#' Create the folder where BEAST2 stores its packages
#'
#' Create the folder where BEAST2 stores its packages,
#' for example \code{~/.beast/2.6} on Linux.
#' Some versions of BEAST2 fail to install a package if this folder is absent,
#' see \url{https://github.com/richelbilderbeek/mauricerinstall/issues/1}.
#' Does nothing if the folder is already present.
#' @inheritParams default_params_doc
#' @return the path to the folder
#' @examples
#' create_beast2_pkgs_folder(
#'   beast2_version = "2.6.0",
#'   home_folder = tempfile()
#' )
#' @author Richèl J.C. Bilderbeek
#' @export
create_beast2_pkgs_folder <- function(
  beast2_version = beastier::get_default_beast2_version(),
  home_folder = path.expand("~"),
  os = rappdirs::app_dir()$os
) {
  beastier::check_os(os)
  # BEAST2 uses only the first two numbers, for example, '2.6' for '2.6.0'
  short_version <- stringr::str_extract(
    beast2_version, "[[:digit:]]+\\.[[:digit:]]+"
  )
  if (is.na(short_version)) {
    stop("Invalid 'beast2_version': '", beast2_version, "'")
  }
  beast_folder <- file.path(home_folder, ".beast")
  if (os == "mac") {
    beast_folder <- file.path(
      home_folder, "Library", "Application Support", "BEAST"
    )
  }
  if (os == "win") {
    beast_folder <- file.path(home_folder, "BEAST")
  }
  pkgs_folder <- file.path(beast_folder, short_version)
  dir.create(pkgs_folder, showWarnings = FALSE, recursive = TRUE)
  pkgs_folder
}
